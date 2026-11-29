# Helper scripts for the tracked-changes manuscript

- `critic_diff.py OLD.qmd NEW.qmd OUT.qmd`: writes NEW with CriticMarkup against OLD
  (insertions and deletions only; citations, formulas and highlighted markers stay outside marks).
- `assemble.py`: used on 2026-11-29 to rebuild the markup outside the Introduction and splice it
  with the hand-edited Introduction.
- `project.py`: carries edits made on the accepted ("final") text back into the tracked-changes
  file without adding markup (added 2026-11-30).
