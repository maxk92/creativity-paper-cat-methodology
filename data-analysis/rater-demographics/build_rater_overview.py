#!/usr/bin/env python3
"""Identifiable rater overview: users sheet + JRT rater results, one row per app account.

Output (gitignored, contains clear names and e-mail addresses -- never commit or share):
    rater_overview_identifiable.xlsx
    rater_overview_identifiable.csv

Run from anywhere:
    ../../.venv/bin/python build_rater_overview.py

Inputs
    * creativity-ratings-psychometrics/data/raw/creativity-data.xlsx       `users` worksheet
      (local download of the rating app's access-restricted Google Sheet; all columns kept
      as they are in the sheet).
    * creativity-ratings-psychometrics/data/raw/rater_pseudonym_key.csv      user_id -> R##
    * creativity-ratings-psychometrics/data/raw/rater_account_merges.csv     duplicate accounts
    * creativity-ratings-psychometrics/data/raw/ratings_long_raw.csv         all submitted ratings
    * creativity-ratings-psychometrics/data/processed/ratings_long_clean.csv valid ratings
    * creativity-ratings-psychometrics/results/data/excluded_raters.csv      JRT exclusions
    * creativity-ratings-psychometrics/results/main/rater_parameters.csv     GRM slope a, SE

With new data: first replace creativity-data.xlsx with a fresh download, run notebook 00 (cleaning, writes the pseudonym key and the
ratings files) and `bash run_pipeline.sh` (JRT fit), then this script. It reads whatever
those steps last wrote; it does not refit anything itself.

Rating counts are per person: ratings from a duplicate account (rater_account_merges.csv)
are counted under the canonical account, and both account rows show the person's numbers.
"""
from pathlib import Path
import sys

import pandas as pd

HERE = Path(__file__).resolve().parent
JRT = HERE.parent / "creativity-ratings-psychometrics"
OUT_STEM = HERE / "rater_overview_identifiable"

SHEET_PATH = JRT / "data/raw/creativity-data.xlsx"   # local download of the (restricted) Google Sheet


def main() -> None:
    if not SHEET_PATH.exists():
        raise FileNotFoundError(
            f"{SHEET_PATH} not found. Download the rating Google Sheet (File > Download > "
            "Microsoft Excel (.xlsx)) and save it under this name.")
    users = pd.read_excel(SHEET_PATH, sheet_name="users")
    users["user_id"] = users["user_id"].astype(str).str.strip()
    sheet_cols = list(users.columns)

    # account merges: duplicate -> canonical user_id
    merge_path = JRT / "data/raw/rater_account_merges.csv"
    merges = pd.read_csv(merge_path, dtype=str) if merge_path.exists() else pd.DataFrame(
        columns=["duplicate_user_id", "canonical_user_id", "note"])
    canon = dict(zip(merges["duplicate_user_id"], merges["canonical_user_id"]))

    key = pd.read_csv(JRT / "data/raw/rater_pseudonym_key.csv", dtype=str)
    pseudo = dict(zip(key["original_rater_id"], key["rater_id"]))

    def to_rater(uid: str):
        return pseudo.get(canon.get(uid, uid))

    users["rater_pseudonym"] = users["user_id"].map(to_rater)
    users["merged_into_account"] = users["user_id"].map(canon)

    # total submitted ratings (all rows in the raw export, incl. "action not recognized")
    raw = pd.read_csv(JRT / "data/raw/ratings_long_raw.csv", dtype={"user_id": str},
                      usecols=["user_id", "action_not_recognized"])
    raw = raw.dropna(subset=["user_id"])
    raw["rater_id"] = raw["user_id"].str.strip().map(to_rater)
    nr = raw["action_not_recognized"].astype(str).str.lower().eq("true")
    total = raw.groupby("rater_id").size().rename("n_ratings_total")
    not_rec = nr.groupby(raw["rater_id"]).sum().rename("n_action_not_recognized")

    # valid ratings: after notebook-00 cleaning (not recognized, out of range, duplicates removed)
    clean = pd.read_csv(JRT / "data/processed/ratings_long_clean.csv", usecols=["rater_id"])
    valid = clean.groupby("rater_id").size().rename("n_ratings_valid")

    excluded = pd.read_csv(JRT / "results/data/excluded_raters.csv", dtype={"rater_id": str})
    excl_reason = excluded.set_index("rater_id")["reason"].rename("jrt_exclusion_reason")

    pars = pd.read_csv(JRT / "results/main/rater_parameters.csv")
    pars = pars.set_index("rater_id")[["n_ratings", "a", "a_se"]].rename(columns={
        "n_ratings": "n_ratings_in_jrt", "a": "discrimination_a", "a_se": "discrimination_a_se"})

    per_rater = pd.concat([total, not_rec, valid, excl_reason, pars], axis=1)
    out = users.merge(per_rater, left_on="rater_pseudonym", right_index=True, how="left")

    out["in_jrt"] = out["discrimination_a"].notna()
    out["discrimination_a_pm_se"] = [
        f"{a:.2f} ± {s:.2f}" if pd.notna(a) and pd.notna(s) else (f"{a:.2f} ± NA" if pd.notna(a) else "")
        for a, s in zip(out["discrimination_a"], out["discrimination_a_se"])]
    for c in ["n_ratings_total", "n_action_not_recognized", "n_ratings_valid", "n_ratings_in_jrt"]:
        out[c] = out[c].astype("Int64")
    out.loc[out["rater_pseudonym"].isna(), "n_ratings_total"] = 0

    # sanity: every pseudonym in the JRT results must map to an account in the sheet
    missing = sorted(set(per_rater.index.dropna()) - set(out["rater_pseudonym"].dropna()))
    if missing:
        print(f"WARNING: raters with ratings but no row in the users sheet: {missing}", file=sys.stderr)

    lead = ["rater_pseudonym", "user_id", "name"]
    jrt_cols = ["n_ratings_total", "n_action_not_recognized", "n_ratings_valid", "in_jrt",
                "jrt_exclusion_reason", "n_ratings_in_jrt", "discrimination_a",
                "discrimination_a_se", "discrimination_a_pm_se"]
    cols = lead + [c for c in sheet_cols if c not in lead] + ["merged_into_account"] + jrt_cols
    out = out[cols]

    # order: R01, R02, ... then accounts without ratings
    num = pd.to_numeric(out["rater_pseudonym"].str.extract(r"(\d+)")[0], errors="coerce")
    out = out.assign(_o=num).sort_values(["_o", "user_id"], na_position="last").drop(columns="_o")

    out.to_csv(OUT_STEM.with_suffix(".csv"), index=False)
    with pd.ExcelWriter(OUT_STEM.with_suffix(".xlsx"), engine="openpyxl") as xw:
        out.to_excel(xw, index=False, sheet_name="raters")
        ws = xw.sheets["raters"]
        ws.freeze_panes = "D2"
        ws.auto_filter.ref = ws.dimensions
        for col in ws.columns:
            width = max(len(str(c.value)) if c.value is not None else 0 for c in col)
            ws.column_dimensions[col[0].column_letter].width = min(max(width + 2, 8), 45)

    print(f"{len(out)} accounts, {out['rater_pseudonym'].notna().sum()} with ratings, "
          f"{int(out['in_jrt'].sum())} in the JRT fit")
    print(f"written: {OUT_STEM.with_suffix('.xlsx')}\n         {OUT_STEM.with_suffix('.csv')}")


if __name__ == "__main__":
    main()
