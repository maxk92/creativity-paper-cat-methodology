"""Compare every CSV of two results folders: python compare_runs.py <old> <new>"""
import sys, pandas as pd, numpy as np
from pathlib import Path
old, new = Path(sys.argv[1]), Path(sys.argv[2])
rows = []
files = sorted({p.relative_to(new) for p in new.rglob("*.csv")} | {p.relative_to(old) for p in old.rglob("*.csv")})
for f in files:
    if f.parts[0] in ("tables", "logs") or f.name in ("krippendorff_by_n_ratings.csv",): continue
    a, b = old / f, new / f
    if not a.exists(): rows.append((str(f), "NEW FILE", "")); continue
    if not b.exists(): rows.append((str(f), "MISSING IN NEW", "")); continue
    A, B = pd.read_csv(a), pd.read_csv(b)
    added = [c for c in B.columns if c not in A.columns]; dropped = [c for c in A.columns if c not in B.columns]
    note = []
    if added: note.append("columns added: " + ", ".join(added))
    if dropped: note.append("COLUMNS DROPPED: " + ", ".join(dropped))
    if len(A) != len(B): rows.append((str(f), f"ROWS {len(A)} -> {len(B)}", "; ".join(note))); continue
    if list(A.columns) != [c for c in B.columns if c in A.columns]: note.append("column order changed")
    maxd, txt = 0.0, []
    for c in A.columns:
        if c not in B.columns: continue
        x, y = A[c], B[c]
        xn, yn = pd.to_numeric(x, errors="coerce").astype(float), pd.to_numeric(y, errors="coerce").astype(float)
        num = xn.notna() & yn.notna()
        if num.any(): maxd = max(maxd, float(np.max(np.abs(xn[num] - yn[num]) / np.maximum(1e-12, np.maximum(np.abs(xn[num]), 1)))))
        rest = ~num
        diff = rest & ~((x.astype(str) == y.astype(str)) | (x.isna() & y.isna()))
        if diff.any(): txt.append(f"{c} ({int(diff.sum())} cells)")
    status = "identical" if maxd == 0 and not txt else ("numeric max rel diff %.2e" % maxd if maxd > 0 else "numbers identical")
    if txt: note.append("text/NA cells differ: " + ", ".join(txt))
    rows.append((str(f), status, "; ".join(note)))
out = pd.DataFrame(rows, columns=["file", "status", "note"])
pd.set_option("display.width", 250); pd.set_option("display.max_colwidth", 150); pd.set_option("display.max_rows", 200)
print(out.to_string(index=False))
if len(sys.argv) > 3: out.to_csv(sys.argv[3], index=False)
