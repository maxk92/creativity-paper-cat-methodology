# Helper scripts for the tracked-changes manuscript

- `critic_diff.py OLD.qmd NEW.qmd OUT.qmd`: writes NEW with CriticMarkup against OLD
  (insertions and deletions only; citations, formulas and highlighted markers stay outside marks).
- `tag_ghosts.py`: writes a copy of the tracked-changes file in which citations/formulas that
  belong to deleted text ("ghosts", kept visible outside the marks) are wrapped in internal
  tags, so that they are not treated as part of the accepted text. Usage in its docstring.
- `project.py`: carries edits made on the accepted ("final") text back into the tracked-changes
  file without adding markup (added 2026-11-30). Library used by `apply_updates.py`.
- `apply_updates.py TAGGED_TRACKED UPDATES OUT_TRACKED OUT_CLEAN [OUT_TAGGED]`: applies a
  writer's `updates.md` (`@@ L<n>` / `@@ AFTER L<n>` blocks keyed to the accepted text) to a
  ghost-tagged tracked file; writes the new tracked file and its accepted ("clean") text.

Round of 2026-11-30: `tag_ghosts.py` → `apply_updates.py` with `_review_work/updates_round1.md`,
then again with `_review_work/updates.md`. The accepted text of each step is
`_review_work/final_state*.qmd`. (`assemble.py`, a one-off from 2026-11-29, is in git history.)
