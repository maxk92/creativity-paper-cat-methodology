"""Write a copy of the tracked-changes file in which citations/formulas that belong to
deleted text (kept visible outside the marks) are wrapped in \\x01...\\x02.

usage: tag_ghosts.py TRACKED BEFORE CLEAN_TAIL_SOURCE HEAD_MANUSCRIPT OUT
  CLEAN_TAIL_SOURCE: the clean text from which abstract and Method..end were generated
  HEAD_MANUSCRIPT:   the clean text from which the Introduction was generated originally
"""
import difflib, os, re, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
tracked, before, clean, head, outp = sys.argv[1:6]
src = open(os.path.join(HERE, "critic_diff.py"), encoding="utf-8").read()
a = '''            if op == "+" or k in ("cite", "math"):
                out.append(t)'''
assert a in src
src = src.replace(a, '''            if op == "+":
                out.append(t)
            elif k in ("cite", "math"):
                out.append("\\x01" + t + "\\x02")''')
b = 're.sub(r"\\](?=-?\\[?@)", "] ", diff_body(ba, bb))'
assert b in src
src = src.replace(b, 're.sub(r"\\](?=[\\x01\\x02]*-?\\[?@)", "] ", diff_body(ba, bb))')
tmp = tempfile.mkdtemp()
open(tmp + "/cd.py", "w", encoding="utf-8").write(src)
def gen(new):
    subprocess.run([sys.executable, tmp + "/cd.py", before, new, tmp + "/o.qmd"], check=True)
    return open(tmp + "/o.qmd", encoding="utf-8").read()
strip = lambda s: s.replace("\x01", "").replace("\x02", "")
iI = lambda s: s.index("\n# Introduction"); iM = lambda s: s.index("\n# Method")
cur = open(tracked, encoding="utf-8").read()
t_new = gen(clean)
tail = re.sub(r"\*\*\[(ANALYSIS PENDING:[^\]]*)\]\*\*", r"**\\[\1\\]**", t_new[iM(t_new):])
front = t_new[:iI(t_new)]
assert strip(front) == cur[:iI(cur)], "front does not reproduce"
if strip(tail) != cur[iM(cur):]:
    A, B = strip(tail), cur[iM(cur):]
    for tg, i1, i2, j1, j2 in difflib.SequenceMatcher(None, A.split("\n"), B.split("\n"), autojunk=False).get_opcodes():
        if tg != "equal":
            for x, y in zip(A.split("\n")[i1:i2], B.split("\n")[j1:j2]):
                for t2, p, q, r, s in difflib.SequenceMatcher(None, x, y, autojunk=False).get_opcodes():
                    if t2 != "equal": print(tg, repr(x[max(0,p-40):q+20]), "=>", repr(y[max(0,r-40):s+20]))
    raise SystemExit("tail does not reproduce")
# Introduction: map ghosts of the original generation onto the hand-edited text
t_old = gen(head)
o_tag = t_old[iI(t_old):iM(t_old)]
o = strip(o_tag); c = cur[iI(cur):iM(cur)]
spans, pos, depth = [], 0, None
for ch in o_tag:
    if ch == "\x01": depth = pos
    elif ch == "\x02": spans.append((depth, pos))
    else: pos += 1
sm = difflib.SequenceMatcher(None, o, c, autojunk=False)
ghost = []
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag != "equal": continue
    for s, e in spans:
        if s >= i1 and e <= i2:
            js, je = j1 + (s - i1), j1 + (e - i1)
            left = c[:js].rstrip(); right = c[je:].lstrip()
            if left.endswith("--}") or right.startswith("{--") or left.endswith("\x02"):
                ghost.append((js, je))
intro = c
for js, je in sorted(ghost, reverse=True):
    intro = intro[:js] + "\x01" + intro[js:je] + "\x02" + intro[je:]
res = front + intro + tail
assert strip(res) == cur
open(outp, "w", encoding="utf-8").write(res)
print("ghosts: front+tail", (front + tail).count("\x01"), "| introduction", len(ghost), "of", len(spans), "original")
