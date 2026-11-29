"""Build a CriticMarkup tracked-changes .qmd from two versions of a Quarto file.

Rules: only {++ ++} and {-- --}; citations / cross-refs (@key, [@...]) are
never inside a mark; marks never cross a line break or a structural token.
"""
import difflib
import re
import sys

old_path, new_path, out_path = sys.argv[1:4]
old = open(old_path, encoding="utf-8").read()
new = open(new_path, encoding="utf-8").read()


def split_yaml(text):
    m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    return m.group(1), text[m.end():]


# ---------------------------------------------------------------- tokens
ATOM = re.compile(
    r"""
    (?P<cite>\[[^\[\]]*@[^\[\]]*\](?!\{)       # [@a; @b, p. 3] or [see @a]
      | -?@[A-Za-z0-9_][\w:.#$%&+?<>~/-]*[\w])  # @key / @fig-x  (narrative)
  | (?P<struct>\{\{<.*?>\}\})                  # shortcodes
  | (?P<math>\$[^$\n]+\$)
  | (?P<code>`[^`\n]+`)
  | (?P<span>\[(?:\\.|\[(?:\\.|[^\[\]\\])*\]|[^\[\]\\])*\]\{[^}]*\})  # [text]{.mark}, one nesting level
  | (?P<strong>\*\*[^*\n]+?\*\*)
  | (?P<em>\*[^*\s][^*\n]*?\*)
  | (?P<nl>\n)
  | (?P<ws>[ \t]+)
  | (?P<word>[^\s]+?(?=\s|$|\[[^\[\]]*@|\*|\$|`|-?@[A-Za-z0-9_])|[^\s])
    """,
    re.X,
)
LINE_START = re.compile(r"^(\s*(?:[-*+]|\d+\.)\s+|#{1,6}\s+|>\s*)")


def tokenize(par):
    """Return list of (kind, text)."""
    toks = []
    for line_i, line in enumerate(par.split("\n")):
        if line_i:
            toks.append(("nl", "\n"))
        if re.match(r"^\s*(:::|```|\{\{<)", line):
            toks.append(("struct", line))
            continue
        m = LINE_START.match(line)
        if m:
            toks.append(("struct", m.group(1)))
            line = line[m.end():]
        pos = 0
        while pos < len(line):
            mm = ATOM.match(line, pos)
            kind = mm.lastgroup
            if kind == "word" and re.search(r"~[^~\s]+~|\^[^^\s]+\^", mm.group()):
                kind = "math"  # sub/superscripts break soul inside marks
            toks.append((kind, mm.group()))
            pos = mm.end()
    return toks


UNMARKABLE = {"cite", "struct", "nl", "math"}


def wrap(toks, op):
    """Wrap a token run in {++ ++}/{-- --}, breaking around unmarkable tokens
    and keeping whitespace at the edges outside the marks."""
    o, c = ("{++", "++}") if op == "+" else ("{--", "--}")
    out, run = [], []

    def flush():
        if not run:
            return
        s = "".join(t for _, t in run)
        lead = s[: len(s) - len(s.lstrip())]
        trail = s[len(s.rstrip()):]
        core = s.strip()
        out.append(lead + (o + core + c if core else "") + trail)
        run.clear()

    for k, t in toks:
        if k in UNMARKABLE:
            flush()
            # a deleted line break / structural token is dropped; inserted kept
            if op == "+" or k in ("cite", "math"):
                out.append(t)
        elif k == "span" and op == "+" and re.fullmatch(r"\[(.*)\]\{\.mark\}", t, re.S):
            # an inserted highlighted marker stays highlighted, outside the marks
            flush()
            out.append(t)
        elif k == "span" and re.fullmatch(r"\[(.*)\]\{\.mark\}", t, re.S):
            # soul's \hl cannot sit inside a pdfcomment markup: drop the
            # highlight wrapper inside marks, keep the text
            run.append(("word", re.fullmatch(r"\[(.*)\]\{\.mark\}", t, re.S).group(1)))
        else:
            run.append((k, t))
    flush()
    return "".join(out)


def diff_par(a, b):
    ta, tb = tokenize(a), tokenize(b)
    sm = difflib.SequenceMatcher(None, ta, tb, autojunk=False)
    ops = sm.get_opcodes()
    # absorb tiny equal islands (<=2 words, no structure) between changes
    merged = []
    for op in ops:
        tag, i1, i2, j1, j2 = op
        if (
            tag == "equal"
            and merged
            and merged[-1][0] != "equal"
            and op is not ops[-1]
            and sum(1 for k, _ in ta[i1:i2] if k not in ("ws",)) <= 2
            and not any(k in UNMARKABLE for k, _ in ta[i1:i2])
        ):
            tag = "replace"
        if merged and tag != "equal" and merged[-1][0] != "equal":
            _, pi1, _, pj1, _ = merged[-1]
            merged[-1] = ("replace", pi1, i2, pj1, j2)
        else:
            merged.append((tag, i1, i2, j1, j2))
    out = []
    for tag, i1, i2, j1, j2 in merged:
        if tag == "equal":
            out.append("".join(t for _, t in tb[j1:j2]))
            continue
        da, db = ta[i1:i2], tb[j1:j2]
        # shared citations in a replaced chunk would otherwise appear twice
        cites_b = [t for k, t in db if k == "cite"]
        da = [(k, t) if not (k == "cite" and t in cites_b) else ("ws", "")
              for k, t in da]
        # a replaced formula: show only the new one (an old formula cannot be
        # struck through and would otherwise stand unmarked next to the new one)
        if any(k == "math" and t.lstrip().startswith("$") for k, t in db):
            da = [(k, t) if not (k == "math" and t.lstrip().startswith("$")) else ("ws", "")
                  for k, t in da]
        if da:
            out.append(wrap(da, "-"))
        if db:
            out.append(wrap(db, "+"))
    s = "".join(out)
    s = re.sub(r"(?<=\S)  +(?=\S)", " ", s)
    return s


def whole(par, op):
    return wrap(tokenize(par), op)


def is_struct_block(p):
    return bool(re.match(r"^\s*(:::|```|\{\{<)", p))


def diff_body(a, b):
    pa = [p for p in re.split(r"\n\s*\n", a.strip("\n"))]
    pb = [p for p in re.split(r"\n\s*\n", b.strip("\n"))]
    sm = difflib.SequenceMatcher(None, pa, pb, autojunk=False)
    out = []
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            out += pb[j1:j2]
            continue
        A, B = pa[i1:i2], pb[j1:j2]
        # pair paragraphs by similarity
        used = set()
        pairs = {}
        for jb, pbb in enumerate(B):
            best, bi = 0.0, None
            for ia, paa in enumerate(A):
                if ia in used:
                    continue
                r = difflib.SequenceMatcher(None, paa.split(), pbb.split(),
                                            autojunk=False).ratio()
                if r > best:
                    best, bi = r, ia
            if bi is not None and best >= 0.4 and not is_struct_block(pbb):
                # keep order monotone
                if all(bi > pairs[k] for k in pairs if k < jb):
                    pairs[jb] = bi
                    used.add(bi)
        ia = 0
        for jb, pbb in enumerate(B):
            if jb in pairs:
                while ia < pairs[jb]:
                    if not is_struct_block(A[ia]):
                        out.append(whole(A[ia], "-"))
                    ia += 1
                out.append(diff_par(A[ia], pbb))
                ia += 1
            else:
                out.append(pbb if is_struct_block(pbb) else whole(pbb, "+"))
        while ia < len(A):
            if not is_struct_block(A[ia]):
                out.append(whole(A[ia], "-"))
            ia += 1
    return "\n\n".join(p for p in out if p.strip()) + "\n"


# ---------------------------------------------------------------- YAML
ya, ba = split_yaml(old)
yb, bb = split_yaml(new)


def get_block(yaml, key):
    m = re.search(rf"^{key}: \|\n((?:  .*\n?|\n)*)", yaml + "\n", re.M)
    return m


def get_scalar(yaml, key):
    m = re.search(rf'^{key}: "(.*)"$', yaml, re.M)
    return m


y_out = yb
for key in ("title", "shorttitle"):
    ma, mb = get_scalar(ya, key), get_scalar(yb, key)
    if ma and mb and ma.group(1) != mb.group(1):
        d = diff_par(ma.group(1), mb.group(1)).replace('"', '\\"')
        y_out = y_out.replace(mb.group(0), f'{key}: "{d}"')

ma, mb = get_block(ya, "abstract"), get_block(y_out, "abstract")
ded = lambda s: "\n".join(l[2:] for l in s.rstrip("\n").split("\n"))
d = diff_body(ded(ma.group(1)), ded(mb.group(1))).rstrip("\n")
d = "\n".join(("  " + l) if l else "" for l in d.split("\n"))
y_out = y_out.replace(mb.group(0), "abstract: |\n" + d + "\n", 1)

# print the changes in the text itself (the filter's default uses PDF
# highlight annotations, which many viewers do not display)
y_out = y_out.replace(
    "        \\sethlcolor{yellow}\n",
    "        \\sethlcolor{yellow}\n"
    "        \\usepackage[normalem]{ulem}\n"
    "        \\AtBeginDocument{%\n"
    "          \\renewcommand{\\criticmarkupadd}[1]{{\\color{blue}\\uline{#1}}}%\n"
    "          \\renewcommand{\\criticmarkuprm}[1]{{\\color{red}\\sout{#1}}}%\n"
    "        }\n", 1)

# activate the critic-markup filter (must run before quarto / citeproc)
y_out = y_out.replace("filters:\n", "filters:\n  - critic-markup\n", 1)

open(out_path, "w", encoding="utf-8").write(
    "---\n" + y_out.rstrip("\n") + "\n---\n\n"
    + re.sub(r"\](?=-?\[?@)", "] ", diff_body(ba, bb))
)
