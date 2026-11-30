"""Carry edits made on the accepted ("final") text back into a CriticMarkup file.

Policy: no new markup. A change inside an existing {++addition++} stays inside
it; a change in unmarked text stays unmarked; {--deletions--} and the citations
or formulas that belong to deleted text ("ghosts", kept visible outside marks)
are left exactly as they are.

Ghosts are marked internally with \x01...\x02 (see tag_ghosts in run_round.py);
they are not part of the accepted text.
"""
import difflib
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))

# tokenizer and mark writer of critic_diff.py (the part between the two markers)
_src = open(os.path.join(HERE, "critic_diff.py"), encoding="utf-8").read()
_part = _src[_src.index("# ---------------------------------------------------------------- tokens"):
             _src.index("def diff_par(")]
_ns = {"re": re, "difflib": difflib}
exec(_part, _ns)
tokenize, wrap = _ns["tokenize"], _ns["wrap"]

G0, G1 = "\x01", "\x02"
SEG = re.compile(r"\{\+\+(.*?)\+\+\}|\{--(.*?)--\}|\x01(.*?)\x02", re.S)
TOK = re.compile(r"\s+|\w+|[^\w\s]")


def segments(line):
    """[(kind, text, raw)] with kind in plain / ins / del / ghost."""
    out, pos = [], 0
    for m in SEG.finditer(line):
        if m.start() > pos:
            out.append(("plain", line[pos:m.start()], line[pos:m.start()]))
        if m.group(1) is not None:
            out.append(("ins", m.group(1), m.group(0)))
        elif m.group(2) is not None:
            out.append(("del", m.group(2), m.group(0)))
        else:
            out.append(("ghost", m.group(3), m.group(0)))
        pos = m.end()
    if pos < len(line):
        out.append(("plain", line[pos:], line[pos:]))
    return out


def accepted(line):
    return "".join(t for k, t, _ in segments(line) if k in ("plain", "ins"))


def _key(tok):
    if tok.isspace():
        return "\n" if "\n" in tok else " "
    return tok


def project(line, new):
    """Return the tracked line carrying the accepted text `new`."""
    segs = segments(line)
    chars, anchors = [], {}         # chars: (char, cls, seg index); anchors by char offset
    for si, (k, t, raw) in enumerate(segs):
        if k in ("plain", "ins"):
            chars += [(ch, k, si) for ch in t]
        else:
            anchors.setdefault(len(chars), []).append(raw)
    acc = "".join(c for c, _, _ in chars)
    spans = [m.span() for m in TOK.finditer(acc)]
    ntoks = TOK.findall(new)
    sm = difflib.SequenceMatcher(None, [_key(acc[a:b]) for a, b in spans],
                                 [_key(t) for t in ntoks], autojunk=False)
    items = []                      # ("a", raw) | ("t", text, cls, seg or None)

    def emit_anchors(lo, hi):
        for i in range(lo, hi):
            for raw in anchors.pop(i, []):
                items.append(("a", raw))

    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        lo = spans[i1][0] if i1 < len(spans) else len(chars)
        hi = spans[i2 - 1][1] if i2 > i1 else lo
        if tag == "equal":
            for off in range(lo, hi):
                emit_anchors(off, off + 1)
                items.append(("t",) + chars[off])
            continue
        emit_anchors(lo, max(hi, lo + 1))
        if tag in ("replace", "insert"):
            cls = None
            for ch, c, _ in chars[lo:hi]:
                if not ch.isspace():
                    cls = c
                    break
            if cls is None:         # pure insertion: class of the text before it
                prev = [it for it in items if it[0] == "t" and not it[1].isspace()]
                if prev:
                    cls = prev[-1][2]
                elif hi < len(chars):
                    cls = chars[hi][1]
                else:
                    cls = "plain"
            for text in ntoks[j1:j2]:
                items.append(("t", text, cls, None))
    emit_anchors(len(chars), len(chars) + 1)

    seg_len = {si: len(t) for si, (k, t, raw) in enumerate(segs) if k == "ins"}

    out, i = [], 0
    while i < len(items):
        it = items[i]
        if it[0] == "a":
            out.append(it[1])
            i += 1
            continue
        j = i
        while j < len(items) and items[j][0] == "t" and items[j][2] == it[2]:
            j += 1
        run = items[i:j]
        if it[2] == "plain":
            out.append("".join(r[1] for r in run))
        else:
            # untouched complete additions are written back verbatim
            k = 0
            buf = []

            def flush():
                if buf:
                    out.append(wrap(tokenize("".join(buf)), "+"))
                    buf.clear()

            while k < len(run):
                si = run[k][3]
                n = seg_len.get(si, 0) if si is not None else 0
                same = (si is not None and k + n <= len(run)
                        and all(r[3] == si for r in run[k:k + n])
                        and "".join(r[1] for r in run[k:k + n]) == segs[si][1])
                if same:
                    flush()
                    out.append(segs[si][2])
                    k += n
                else:
                    buf.append(run[k][1])
                    k += 1
            flush()
        i = j
    res = "".join(out)
    res = res.replace("{++++}", "")
    return res
