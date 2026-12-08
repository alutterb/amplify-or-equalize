
> reviewer · google/gemini-4-neon

✱ Glob "**/*" in analysis · 52 matches
→ Read chunks/01-model.md
→ Read analysis/measures.py
→ Read analysis/queries.py
→ Read analysis/door.py
→ Read analysis/cohorts.py
→ Read analysis/figures/fig2-door.png
→ Read analysis/figures/fig3-marker-and-reach.png
→ Read analysis/data/m5_notes.txt
→ Read analysis/data/m6_notes.txt
→ Read analysis/data/m6b_notes.txt
→ Read analysis/data/m1_smallest.txt
→ Read analysis/data/raw/m1_independent.json
→ Read analysis/data/raw/m4_independent_top.json
→ Read analysis/data/raw/f1_independent_source_2024.json [limit=150, offset=1]
→ Read analysis/data/raw/f1_independent_marker_source_2024.json [offset=1, limit=150]
→ Read analysis/data/raw/f1_independent_solo_source_2025.json [limit=100, offset=1]
→ Read analysis/data/raw/f1_independent_source_2024.json [limit=100, offset=1250]
→ Read analysis/data/raw/f1_independent_source_2023.json [limit=100, offset=1250]
→ Read analysis/data/raw/f1_independent_source_2025.json [limit=100, offset=1250]
→ Read analysis/data/raw/f1_independent_marker_source_2024.json [limit=100, offset=1090]
→ Read analysis/data/m6_authors.csv [limit=1010, offset=1]
→ Read analysis/data/m6b_authors.csv [offset=1, limit=200]
→ Read analysis/data/raw/m2_independent_marker.json [limit=170, offset=1]
→ Read analysis/data/raw/m2_independent_abstract.json [limit=170, offset=1]
→ Read analysis/data/raw/m2_university_marker.json [limit=170, offset=1]
→ Read analysis/data/raw/m2_university_abstract.json [limit=170, offset=1]
✱ Glob "**/*" in sources · 1 match
→ Read analysis/data/raw/f1_independent_source_2023.json [offset=100, limit=260]
→ Read analysis/data/raw/f1_independent_source_2025.json [offset=100, limit=350]
→ Read analysis/data/raw/f1_independent_source_2025.json [offset=450, limit=120]
→ Read analysis/data/raw/f1_independent_marker_source_2024.json [offset=150, limit=160]
→ Read analysis/data/raw/m1_independent_wide.json [limit=105, offset=1]
→ Read analysis/data/raw/m1_independent_solo.json [offset=1, limit=105]
→ Read analysis/data/raw/m1_independent_journal.json [limit=105, offset=1]
→ Read analysis/data/raw/f2_zenodo_all.json [limit=105, offset=1]
→ Read analysis/data/raw/f3_university_solo.json [offset=1, limit=105]
→ Read analysis/data/raw/f3_all_solo.json [limit=105, offset=1]
→ Read analysis/data/raw/m3_independent_marker_field.json [offset=750, limit=120]
→ Read analysis/data/raw/m3_independent_abstract_field.json [limit=120, offset=750]
## Wrong

1. **M6 and M6b sample articles, not distinct authors, and size-bias distorts the 5+-works claim (lines 21, 25, 27; milestone draft).** Unlike M5 (`cohorts.py` line 91), `m6()` draws 500 articles per year and writes one row per article without dropping repeat authors (`m6_authors.csv` shows repeated prolific authors, e.g., `(51, 10)` and `(71, 14)` seven times each in the 2019 draw of 500 out of 838 articles, and `(0, 31)` twice in 2025). So `470` and `378` (line 25) are counts of sampled *articles* whose author has a profile, not distinct authors, and authors are weighted in proportion to their articles that year. This matters most on line 27: saying *"In the 2025 sample 24% of them [these newcomers] have five or more works in that same year"* mistakes an article-weighted share for an author-level share. Because sampling articles selects a 10-paper newcomer roughly 10 times as often as a 1-paper newcomer (the inspection paradox), 24% is the share of *sampled newcomer articles* written by authors with 5+ works that year, not the share of *newcomers* who publish 5+ works. Reframe lines 21, 25, and 27 accurately in terms of sampled articles (noting that repeat authors are not dropped and prolific authors carry more weight). In `records/milestone-draft.json`, *"about half of the sampled authors were new to the database"* repeats this conflation and also drops the condition *among those with a profile* (122 of 500 sampled 2025 articles had no profile, so 178 of 378 profiled articles—36% of all 500—were verified newcomers).

2. **A tie-handling bug in `analysis/measures.py` corrupts the M3 Spearman bootstrap interval (line 57).** `ranks()` (`measures.py` lines 104–108) uses `result[np.argsort(values)] = np.arange(len(values))`, assigning distinct consecutive ranks to ties instead of average ranks (midranks). Resampling 12 fields with replacement creates duplicate fields in 99.995% of resamples, and identical tie-breaking in both `xs[pick]` and `ys[pick]` injects artificial positive correlation. The notebook output (cell 13) shows the bug directly: for the three strictly anti-monotonic fields (`against_trend` 0.80, 1.03, 1.13 vs marker change +7.34, +6.08, +3.88), where every non-constant resample has true Spearman correlation `−1.00`, the code reports `−1.00 (−1.00 to +1.00)` because constant draws `[A, A, A]` get ranks `[0, 1, 2]` in both variables and evaluate to `+1.00` instead of `NaN`. Fix `ranks()` to assign midranks to ties (so constant draws yield `NaN`) and recompute the bootstrap intervals in the notebook and on line 57.

3. **Wrong lower bound for the four alternative threshold pairs (line 53).** Line 53 states that *"With four other pairs of thresholds the 2024 figure without the selected journals is between 17.6% and 19.7%."* In notebook cell 17, the four other pairs give 18.1%, 18.8%, 18.7%, and 19.7%, so their range is **18.1% to 19.7%** (17.6% is the baseline rule of 20 articles and 50%; across all five pairs it is 17.6% to 19.7%).

## Needs a qualification

1. **M3 omits the `against_trend` rank correlation (`−0.38`) promised in `analysis/plan.md` (line 57).** The first amendment of `analysis/plan.md` commits to reporting M3's rank correlation for both test 1's quotient and the ratio against 2015–2022 constant growth. Line 57 reports only the quotient (`+0.24`) and leaves out `against_trend` (`−0.38` in cell 13), which flips sign and corresponds to the trend-adjusted measure the chunk itself argues for in M1. Add one clause reporting both (with the corrected bootstrap intervals).

2. **Several post-hoc amendments are not flagged as promised on line 9 (lines 23, 33).** Line 9 promises *"we say below which numbers come from one [an amendment]."* The university citation comparison on line 33 (`14% to 16%`, M4b, second amendment) and look-ups F1–F3 on line 23 (second, third, and fifth amendments) are reported without stating they were added after seeing earlier counts. A brief clause noting that M4b and look-ups F1–F3 were added as amendments afterwards keeps the promise on line 9.

3. **English-language selection and `[Kobak25]`'s `"only a lower bound"` (lines 9, 31).** As `analysis/plan.md` notes before looking, *"independent researcher"* is an English phrase whereas *university* (`education`) spans all languages; non-English abstracts cannot contain the ten English marker words, which helps explain why the independent marker share was already 2.5× higher than the university share in 2018–2019 before the tools existed. Also, in `[Kobak25]`, `"only a lower bound"` refers to *excess* vocabulary above the pre-2023 baseline, not a raw 10-word share (which is 1.7% in 2018–2019 when tool use was zero, and may also miss newer models whose phrasing shifted in 2025). Add a short clause noting the English-language filter and that it is the excess over baseline, rather than the raw share, that acts as a lower bound.

## Wants more

1. **Mention M0 briefly.** `chunks/00-plan.md` lists M0 as part of chunk `02-record` and the notebook computes it, but the chunk never mentions it. A sentence in the appendix noting what M0 shows (e.g., education's share dipping from 71.7% in 2024 to 68.8% in 2025 alongside the jump in no-institution records in F2) would align the chunk with the plan.
2. **Polish Figure 2's caption and Figure 3a's unmentioned series.** Figure 2's caption says *"Solid lines are the counts"* when the y-axis plots *rates* per 1,000 university articles. Figure 3a plots a third line (`independent, one author`, from F3) that is never mentioned in the text or caption; either add a phrase about it or remove it from the panel.

## Verdict

The chunk is clear, well-paced, and admirably honest about weak intervals, confounded tests, and the sixteen journals driving the 2024 spikes, and its core counts match the saved OpenAlex outputs. It needs one revision pass to fix the article-vs-author size-bias error in M6 (and the milestone draft), fix the tie-ranking bug in `measures.py` for the M3 bootstrap interval, correct the 18.1% lower bound on line 53, and add the three brief qualifications above. None of these require new API queries.

SCORE: 82
