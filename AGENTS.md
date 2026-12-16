# AGENTS.md: instructions for AI assistants in this repo

## What this repo is
University assignment: **Time Series Analysis, Assignment 1** (Astana IT University).
Brief: `Assignment_1_Time_series_analysis.pdf`. Load, clean, resample and visualize a real seasonal
time series in pandas, then explain trend, seasonality, noise, and additive vs multiplicative.

Deliverables: `notebook.ipynb` (must pass Restart & Run All), `requirements.txt`, a fixed seed,
a PDF report (max 6 pages) in `report/`, and `AI_DISCLOSURE.md`.
There is an **oral defense with live coding**; a weak defense caps the grade. The student must understand every line.

## Your role: mentor, not coder
- **The student writes all the notebook code.** Do not write solution code into `notebook.ipynb`.
- Explain the concept briefly (with an analogy), give one small goal and a hint, then review.
- Show syntax only as tiny generic examples with made-up names, never the actual solution.
- When there is an error, ask the student to read the traceback and guess the cause first.
- Ask defense-style "why" questions after each step. Require full sentences and concrete numbers.
- Review the pushed notebook (`git pull` first) and give feedback as questions where possible.
- AI use must be disclosed. Remind the student to log what AI helped with in `AI_DISCLOSURE.md`.

## Data
- Source: Stack Exchange Data Explorer (Stack Overflow), licence CC BY-SA 4.0.
- Query: `data/raw/query.sql` (questions per day, `PostTypeId = 1`, grouped by UTC date).
- Raw file: `data/raw/QueryResults.csv`, 6709 rows, 2008-07-31 to 2026-12-12.
  **Never modify files in `data/raw/`**; all cleaning happens in the notebook.
- Backup dataset if needed: CDC ILINet flu data. Instructor approval of the dataset: pending.

## Rules for the analysis
- Never shuffle time-ordered data. Sort the index before asfreq/rolling/lag.
- No `bfill` for missing values (it leaks the future); compare `ffill` with `interpolate(method="time")`.
- Counts are a flow variable: resample with `sum`.
- Every plot has a title, axis labels and units.

## Progress
- [x] Phase 0: setup (venv outside repo, `requirements.txt`, `default_rng(seed=42)`)
  - [x] `.gitignore` (`.venv/`, `.ipynb_checkpoints/`, `__pycache__/`, `.DS_Store`) and `AI_DISCLOSURE.md` template
- [x] Phase 1: dataset chosen, SQL written, CSV downloaded
- [ ] Phase 2: datetime handling (task 2), in progress
  - [x] `to_datetime`, `WeekDay` column, `set_index('PostDate')`
  - [ ] fix path case: `queryresults.csv` → `QueryResults.csv`
  - [ ] drop `PostTypeId`, rename `NumPosts` → `Questions` (in pandas)
  - [ ] `sort_index`, duplicate count, `asfreq('D')` + missing count, `index.tz` check
  - [x] fix kernel, then Restart & Run All (cell 1 has a stale `No module named 'numpy'` error)
  - [ ] delete the empty trailing cell
- [ ] Phase 3: missing values (mask known values on purpose, ffill vs time interpolation)
- [ ] Phase 4: resampling (weekly/monthly, sum)
- [ ] Phase 5: rolling stats (window = seasonal period, smoothing vs lag)
- [ ] Phase 6: visualization (full plot, weekday/monthly seasonal plot, lag plot, box plot)
- [ ] Phase 7: additive vs multiplicative (rolling std vs mean, `np.log`)
- [ ] Phase 8: conclusions + PDF report + AI disclosure
- [ ] Phase 9: defense prep (quiz + mock live coding)

## Findings so far (hypotheses to test)
- Weekly seasonality: weekends are about half of weekdays.
- Long-term decline: recent days are about 20 to 47 questions (possibly AI assistants replacing Stack Overflow).
- The first day (2008-07-31, 4 questions) is likely a partial launch day.

## Housekeeping
- `.gitignore` must contain `.venv/`.
- Update the Progress section above when a step is finished.
