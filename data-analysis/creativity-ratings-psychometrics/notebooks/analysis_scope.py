"""Which event types belong to the analysis (single place for this decision, 2026-12-09).

The first days of data collection (9-18 October 2025) presented clips of five event types
that were not part of the stimulus pool afterwards. Ratings of these actions are removed
at the start of the cleaning in notebook 00, so no result is computed on them; the
untouched sheet export (data/raw/ratings_long_raw.csv) still contains them.

Used by notebooks/00_data_loading_preprocessing.ipynb and notebooks/nonrecognition_summary.py.
Type labels are those of the event database (column `type`).
"""

EXCLUDED_EVENT_TYPES = ["Clearance", "Foul Won", "Dispossessed", "Interception", "Error"]

# Under review (decision open): "Miscontrol" and "throwin" were sampled until November 2025
# only. They stay in the analysis for now; to drop them, add them to the list above.
