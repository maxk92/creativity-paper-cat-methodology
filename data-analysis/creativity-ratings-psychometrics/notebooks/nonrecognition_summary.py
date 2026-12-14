"""Descriptive summary of the "action not recognised" flag in the raw export (added 2026-12-08).

Counts submitted rows and non-recognition flags by recorded event type, match, action and
retained rater. The denominator is every submitted row of data/raw/ratings_long_raw.csv
for the event types of the analysis (rows for EXCLUDED_EVENT_TYPES in analysis_scope.py are
left out, as in notebook 00), before any other exclusion or duplicate handling; it is not
the number of assigned clips. No model is fitted. Accounts are unified and raters pseudonymised
exactly as in notebook 00 (data/raw/rater_account_merges.csv, rater_pseudonym_key.csv).
Rows whose account is not in the pseudonym key stay in the type, match and action
summaries and are left out of the rater summary. No original rater ID is written.

Run from the analysis folder (bash run_diagnostics.sh does):
    ../../.venv/bin/python notebooks/nonrecognition_summary.py
Reads data/raw/ (no download) and <results>/data/ratings_wide.csv; writes to
<results>/supplement/: nonrecognition_by_type.csv, nonrecognition_by_match.csv,
nonrecognition_by_action.csv, nonrecognition_by_retained_rater.csv and
nonrecognition_summary.csv (counts, date range and SHA-256 of the inputs).
JRT_RESULTS=<folder> selects another results folder (as in R/jrt_functions.R).
"""
import hashlib
import os
from pathlib import Path

import pandas as pd

from analysis_scope import EXCLUDED_EVENT_TYPES

ROOT = Path(__file__).resolve().parent.parent
RES = Path(os.environ.get("JRT_RESULTS") or ROOT / "results")
RAW = ROOT / "data" / "raw"
MIN_ROWS_MATCH = 20      # matches with at least this many submitted rows enter the match comparison
HIGH_SHARE_MATCH = 0.25  # "more than 25% flagged"


def sha256(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def summary(data, group):
    return (data.groupby(group)["flag"].agg(submitted_rows="size", flags="sum", proportion="mean").reset_index())


def main():
    raw_f, ev_f, wide_f = RAW / "ratings_long_raw.csv", RAW / "action_events_raw.csv", RES / "data" / "ratings_wide.csv"
    raw = pd.read_csv(raw_f, dtype={"user_id": str, "id": str})
    events = pd.read_csv(ev_f, dtype={"id": str}, low_memory=False)
    merges = pd.read_csv(RAW / "rater_account_merges.csv", dtype=str)
    key = pd.read_csv(RAW / "rater_pseudonym_key.csv", dtype=str)
    raw["rater"] = (raw["user_id"].replace(dict(zip(merges.duplicate_user_id, merges.canonical_user_id)))
                    .map(dict(zip(key.original_rater_id, key.rater_id))))
    # The raw flag is boolean in the freeze of 2026-12-08; validate this on future freezes.
    assert pd.api.types.is_bool_dtype(raw["action_not_recognized"]), "action_not_recognized is not boolean"
    raw["flag"] = raw["action_not_recognized"].fillna(False).astype(bool)
    raw = raw.merge(events[["id", "match_id", "type"]], on="id", how="left", validate="many_to_one")
    assert raw[["match_id", "type"]].notna().all().all(), "submitted action without event record"
    n_export = len(raw)
    raw = raw[~raw["type"].isin(EXCLUDED_EVENT_TYPES)].copy()  # same scope as the cleaning in notebook 00
    wide = pd.read_csv(wide_f)
    retained = set(wide.columns) - {"product_id"}
    unmapped = raw["rater"].isna()
    assert raw.loc[unmapped, "flag"].all(), "an unmapped row carries a rating: check the pseudonym key"

    types = summary(raw, "type").sort_values("submitted_rows", ascending=False)
    by_match = summary(raw, "match_id")
    by_action = summary(raw, "id").rename(columns={"id": "product_id"})
    by_rater = summary(raw[raw["rater"].isin(retained)], "rater").rename(columns={"rater": "rater_id"})
    assert len(by_rater) == len(retained), "a retained rater has no raw rows"
    eligible = by_match[by_match["submitted_rows"] >= MIN_ROWS_MATCH]
    top = eligible.loc[eligible["proportion"].idxmax()]
    final_events = wide[["product_id"]].merge(events[["id", "match_id"]], left_on="product_id", right_on="id",
                                              how="left", validate="one_to_one")
    assert final_events["match_id"].notna().all()
    ts = pd.to_datetime(raw["timestamp"])
    only = by_action["proportion"] == 1

    rows = [
        ("exported_rows", n_export), ("rows_excluded_event_types", n_export - len(raw)),
        ("submitted_rows", len(raw)), ("flags", int(raw["flag"].sum())),
        ("actions_submitted", raw["id"].nunique()), ("matches_submitted", raw["match_id"].nunique()),
        ("matches_in_analysis_sample", final_events["match_id"].nunique()),
        ("rows_account_not_in_pseudonym_key", int(unmapped.sum())),
        ("retained_raters", len(by_rater)),
        ("actions_only_flagged", int(only.sum())),
        ("actions_only_flagged_at_least_2_rows", int((only & (by_action["submitted_rows"] >= 2)).sum())),
        ("match_proportion_median", by_match["proportion"].median()),
        ("matches_at_least_20_rows", len(eligible)),
        ("matches_at_least_20_rows_more_than_25pct_flagged", int((eligible["proportion"] > HIGH_SHARE_MATCH).sum())),
        ("match_proportion_max_at_least_20_rows", top["proportion"]),
        ("match_max_flags", int(top["flags"])), ("match_max_submitted_rows", int(top["submitted_rows"])),
        ("retained_rater_proportion_median", by_rater["proportion"].median()),
        ("retained_rater_proportion_min", by_rater["proportion"].min()),
        ("retained_rater_proportion_max", by_rater["proportion"].max()),
        ("first_submission_date", ts.min().date().isoformat()), ("last_submission_date", ts.max().date().isoformat()),
        ("ratings_long_raw_sha256", sha256(raw_f)), ("action_events_raw_sha256", sha256(ev_f)),
        ("ratings_wide_sha256", sha256(wide_f)),
    ]
    out = RES / "supplement"
    out.mkdir(parents=True, exist_ok=True)
    for name, df in [("nonrecognition_by_type", types), ("nonrecognition_by_match", by_match),
                     ("nonrecognition_by_action", by_action), ("nonrecognition_by_retained_rater", by_rater),
                     ("nonrecognition_summary", pd.DataFrame(rows, columns=["quantity", "value"]))]:
        df.to_csv(out / f"{name}.csv", index=False)
        print(f"  wrote {(out / name).relative_to(RES.parent) if RES.parent in (out / name).parents else out / name}.csv")
    print(pd.DataFrame(rows, columns=["quantity", "value"]).to_string(index=False))
    print(types.to_string(index=False))


if __name__ == "__main__":
    main()
