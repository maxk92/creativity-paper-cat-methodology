"""Apply a writer's updates.md (keyed to the accepted text) to a ghost-tagged tracked file.

usage: apply_updates.py TAGGED_TRACKED UPDATES OUT_TRACKED OUT_CLEAN [OUT_TAGGED]
  @@ L<n>        replace line n (empty block deletes it)
  @@ AFTER L<n>  insert the block's lines after line n (as plain text, no markup)
No new markup is created (see project.py). Ghost tags are removed in the output.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import project as P  # noqa: E402

tagged, upd, out_t, out_c = sys.argv[1:5]
out_tagged = sys.argv[5] if len(sys.argv) > 5 else None
lines = open(tagged, encoding="utf-8").read().split("\n")
u = open(upd, encoding="utf-8").read()
body = u.split("\n@@ NOTES", 1)[0]

repl, after = {}, {}
for m in re.finditer(r"^@@ (AFTER )?L(\d+)[ \t]*\n(.*?)(?=^@@ |\Z)", body, re.S | re.M):
    n = int(m.group(2))
    txt = m.group(3).strip("\n")
    if m.group(1):
        assert n not in after, f"two AFTER blocks for L{n}"
        after[n] = txt.split("\n")
    else:
        assert n not in repl, f"two blocks for L{n}"
        assert "\n" not in txt, f"L{n}: replacement must be one line"
        repl[n] = txt
assert all(1 <= n <= len(lines) for n in list(repl) + list(after))
for n, t in repl.items():
    assert "{++" not in t and "{--" not in t, f"L{n}: CriticMarkup in replacement"

out, deleted = [], []
for i, line in enumerate(lines, 1):
    if i in repl:
        new = P.project(line, repl[i])
        if new.strip() == "" or repl[i].strip() == "" and not re.search(r"\{--|\x01", new):
            deleted.append(i)
        else:
            out.append(new)
    else:
        out.append(line)
    if i in after:
        out.extend(after[i])

# collapse runs of blank lines left by deletions
res, blank = [], 0
for l in out:
    blank = blank + 1 if l.strip() == "" else 0
    if blank <= 1:
        res.append(l)
strip = lambda s: s.replace("\x01", "").replace("\x02", "")
# two marks of the same kind that became adjacent break the critic-markup filter
fix = lambda s: s.replace("--}{--", "--} {--").replace("++}{++", "++} {++")
open(out_t, "w", encoding="utf-8").write(fix(strip("\n".join(res))))
open(out_c, "w", encoding="utf-8").write("\n".join(P.accepted(l) for l in res))
if out_tagged:
    open(out_tagged, "w", encoding="utf-8").write(fix("\n".join(res)))
print(f"replaced {len(repl) - len(deleted)}, deleted {len(deleted)}, insert blocks {len(after)}"
      f" ({sum(len(v) for v in after.values())} lines)")
