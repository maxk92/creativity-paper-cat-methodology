# Video cutting procedure (rating-study stimuli)

Summary of how the action clips shown in the rating experiment were cut from the
full-match broadcast videos. Source: `01-rating-study/video-processing/cut_videos.py`
(with `action_types_config.py`), checked against the clips themselves on 2026-12-10.

## Procedure

1. **Events.** One clip was cut per StatsBomb event of the types Pass, Cross,
   Dribble and Shot. Each clip is named after the event ID.
2. **Synchronisation.** StatsBomb timestamps count from the kick-off of each half,
   so a per-match, per-half offset (kick-off time within the video file) was added
   to the event timestamp to get the position in the video:
   `video time = event timestamp + offset of the respective half`.
3. **Clip start.** Each clip starts 1.5 s before the event timestamp.
4. **Clip length.** The clip length is the event duration recorded by StatsBomb
   (rounded to 0.1 s; missing durations treated as 0) plus a padding that depends
   on that duration, capped at 9 s:

   | Event duration | Padding | Clip length | Footage after the event ends |
   |---|---|---|---|
   | < 2 s | + 4.0 s | 4.0–5.9 s | 2.5 s |
   | 2 to < 4 s | + 3.0 s | 5.0–6.9 s | 1.5 s |
   | ≥ 4 s | + 1.5 s | 5.5–9.0 s (cap) | 0 s |

   Because the 1.5 s lead-in is part of the clip length, the footage after the end
   of the event is the padding minus 1.5 s (last column). Events longer than 7.5 s
   are truncated by the 9 s cap.
5. **Cutting.** Clips were cut with FFmpeg (frame-accurate seek, re-encoded to
   H.264) at the source format of 1920 × 1080 px and 25 fps. Audio was removed.

## Suggested wording

> Video clips were cut automatically from the full-match broadcast recordings with
> FFmpeg, based on the StatsBomb event data. For each pass, cross, dribble and shot,
> the event timestamp was mapped onto the video using a match- and half-specific
> kick-off offset. Each clip started 1.5 s before the event timestamp and lasted for
> the event duration plus a padding of 4 s (events shorter than 2 s), 3 s (events of
> 2 to 4 s) or 1.5 s (events of 4 s or longer), up to a maximum of 9 s. Clips thus
> showed the action together with 1.5 s of preceding play and, for events shorter
> than 4 s, 1.5 to 2.5 s of subsequent play. Clips were presented without audio at
> 1920 × 1080 px and 25 frames per second.

## What was verified

- 681 clips of the current stimulus set (`00-data/video-set-oct26/`) were compared
  with the event durations in `statsbomb_event_data.duckdb`: every clip length
  matches the rule above to within 0.02 s (one frame = 0.04 s). All are
  1920 × 1080, 25 fps, without audio. Their lengths range from 4.0 to 7.2 s
  (mean 4.9 s).
- The app serves 2,910 clips in total. The remaining clips are stored only on the
  external drive and were not checked.

## To confirm before submission

- **How the offsets were determined** (e.g. manually, by locating the kick-off of
  each half in the video). They are stored as `offset_1hz` / `offset_2hz` in
  `00-data/statsbomb_allmatches_offset.csv`; the procedure itself is not documented
  in the cutting script.
- **"Cross"** is not a native StatsBomb event type (crosses are a pass attribute),
  so it was derived when the event database was built. Report how, if the action
  types are described in the paper.
- Clip length range and mean above refer to the 681 checked clips, not to all 2,910.
