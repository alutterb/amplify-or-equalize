# The frame: title, abstract, claims, predictions, log, forecast, accountability, reproduction

*Chunk 04. Parts 1, 2, 3, 5, 9, 10, 11 and 12 of the write-up, and three appendix notes.*

## Title

1. The same AI equalizes one pair of people and amplifies another, depending on whether they differ more on the steps it takes or the steps it leaves
2. With the same AI for everyone, an expert's lead moves to the steps still done by hand
3. Whether AI amplifies or equalizes research expertise is decided by the steps it leaves to people

## Note

*Written by an AI model and reviewed by a second AI model, on a question set by the author. No person has checked it. [Accountability](#accountability) says who did what.*

The title is the first of three candidates. The other two are *With the same AI for everyone, an expert's lead moves to the steps still done by hand* and *Whether AI amplifies or equalizes research expertise is decided by the steps it leaves to people*.

`[AUTHOR NEEDED]` The author's choice among the three titles.

## Abstract

In a Lean-checked model where step times add and all share one instant AI, an expert's lead becomes their lead on the steps done by hand; in two invented examples it falls from 16.1-fold to 4.5-fold and rises from 1.6-fold to 4-fold. Seven of eight advance model predictions held, and the main data prediction passed tests that proved too easy: self-described independent researchers' articles had outgrown university articles by 26% a year since 2015 and kept that pace. Dropping each assumption in Lean changes the answer: unequal access separates equals, a slow AI can narrow a lead an instant one widens, and if step qualities multiply, an expert no worse on the AI's steps cannot pull further ahead. The data end before the premise that AI solves hard questions came near to holding, a 2025 doubling of sole-author independent articles is unexplained, and no person has tested any claim.

## Claims ledger

The claims keep the numbers of the plan, `chunks/00-plan.md`. Claim 3 is reworded from the plan's prediction to what the counts showed.

| # | Claim | Evidence | What would show it false | Status |
| --- | --- | --- | --- | --- |
| 1 | In a model where step times add up, with one instant AI for both people, the lead afterwards (how many times more one person produces than the other) is the lead on the steps left. It widens exactly when that exceeds the lead on the AI's steps, and narrows exactly when it is smaller. | Figure 1. `leadAfter_zero`, `lead_widens_iff`, `lead_narrows_iff`. Assumptions dropped: `unequal_access_makes_a_lead`, `machine_time_can_reverse`, `product_criterion_fails`. | Data cannot refute a proof. They can refute its use: a pair with equal access, a fast AI and both step leads measured, whose lead moved the other way. | Supported. Proved in Lean, not tested on people. |
| 2 | With the AI, whether a person can finish a result in their time budget (the door) depends on that budget, the machine's time and their time on the steps left, no longer on their time on the AI's steps. The door can open while a lead widens, and the difference in outputs (the gap) can widen while the lead narrows. | `entry_ignores_taken`, `not_contributesAfter_of_left_gt`, `contributesAfter_of_left_lt`, `door_opens_and_lead_widens`, `gap_widens_while_lead_narrows`. | For its use: two people with the same AI, budget and time on the steps left, of whom only one contributes. | Supported. Proved in Lean, not tested on people. |
| 3 | Independent articles grew about 26% a year against university articles from 2015 to 2022, and the total kept that pace through 2025. The sole-author ones doubled in 2025, and in a sample 47% of their authors with a profile had no earlier work in the database, against 24% in 2019. | Figure 2. Measurements M1 and M6, with M6's control. | A later snapshot with the 2025 sole-author count back on its trend, or a check by hand showing that the new profiles belong to earlier authors. | Partial. It describes and gives no cause. The plan's version passed tests that were too easy. |
| 4 | As planned: the reach of independent articles did not follow their numbers, and among people already publishing the tools did not favour the most published. | Figure 3. Measurement M4 with look-up F1, and M5 with R = 1.11 (0.64 to 1.87). | As registered: the threshold of D4 is missed, or R is above 1.15. | Unsupported. Both thresholds were met, but sixteen journals move the citation figure and the interval for R is wider than its band. |
| 5 | Under the premise that AI can solve hard research questions, the steps left are posing and checking. Newcomers get in where posed questions have machine-checkable answers, and experts keep a lead where checking needs them. | Claims 1 and 2, read against the record of AI work on Erdős's problems [TaoWiki] [ErdosCaveats] [ErdosWhatToDo]. | A field with public open questions and machine checking where outsiders still do not get in, or a field without them where they do. | Partial. A reading of one field and a handful of cases. |

## Predictions registered in advance

The predictions are in `records/predictions.md`, committed on 8 December 2026 at 04:57 UTC (commit 5e90d83), before any search, query or proof. The newcomer prediction is in `analysis/plan.md` (commit d44b0a5, 05:28), before any query that returned counts. The appendix names the theorem behind each model prediction.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| A1 to A7: seven statements of the model can be proved | as stated | Held, all seven. |
| A8: when step qualities multiply, the quality ratio never widens | as stated | Missed. It can widen (`quality_ratio_can_widen`) unless the expert is at least as good on the AI's steps. |
| B1 to B5: what five sources report ([DellAcqua23], [Otis24], [IdeTalamas25], [Kusumegi25], [GansGoldfarb26]). B8: we find no published study of both the share and the citations of papers from authors outside institutions. D6: the database answers without a key | as stated | Held. For B8, none was found in fifteen searches. |
| B6: the two-person condition is in no published source | none found | Held narrowly. [AutorThompson25] has the logic for occupations. |
| B7: the Erdős record shows people without research posts with Lean-checked AI solutions | at least one | Held in part. One named case in a news report [TechCrunch26], whose tool it does not call Lean. |
| D1: independent articles per 1,000 university articles, 2024–2025 over 2018–2019 | at least 1.5, and above a straight line | Held, 4.06. Steady growth passes both, so it tells little. |
| D2: marker words more common in independent than in university abstracts, 2024–2025 | higher | Held, 9.7% against 4.6%, and it was also higher before the tools. |
| D3: across fields, the door rose more where marker words rose more | positive rank correlation | Not testable. Three fields had enough articles. |
| D4: the share of independent articles in the top-cited tenth, over the same share for all articles, later against earlier | lower | Held, 1.88 against 2.07, and it tells nothing, since sixteen journals move it. |
| D5: the cohort ratio R | 0.85 to 1.15 | Held at 1.11. Its interval, 0.64 to 1.87, is wider than the band. |
| Newcomer share among sampled authors with a profile, for sole-author independent articles, 2025 against 2019 | higher | Held, 47% against 24%. The control rose from 15% to 25%. |

Three more predictions, C1 to C3, were about the review loop itself. They are in the appendix with their outcomes.

## Decision log

From the dated commits and the reviews. Times are UTC on 8 December 2026.

- **04:57, commit 5e90d83.** Predictions committed. The first idea was already the split into steps, because the write-up of the author's earlier loop [EarlierLoop] treated a whole piece of work as one of two kinds, so one result could not be both.
- **Searching, before 05:28.** [AutorThompson25] turned out to hold the same logic for occupations. What we claim as new shrank to the exact two-person condition, with entry kept apart and each assumption dropped in Lean.
- **Proving, before 05:28.** A8 was false as stated. The hypothesis it needs and a counterexample without it went into Lean (22b73a9).
- **05:28 to 05:29.** Analysis plan (d44b0a5), plan (70d81dd), then the riskiest step (aec1aaf). The registered tests passed and were too easy, so a constant-growth test was added and claim 3 reworded.
- **05:31 to 05:38, commits 159f55b to 6ad523b.** Each surprise led to a look-up, recorded as a dated amendment. The 2024 peaks sat in sixteen journals, which ended citations as a measure of reach. The doubled newcomer share led to the control sample. The comparison across fields had three fields, a dead end, and the cohort comparison could not tell.
- **06:01, commit c76a7fe.** The reviewer scored the plan 84 and marked four points wrong, each a sentence that did not match its theorem or its records. The revision passed at 95 (cc86d8d).
- **06:37 to 07:04, commits ea0e13b to 46df054.** The reviewer scored the section on the data 82 and the one on attempts to break it 86. The newcomer share had counted sampled articles where the text said authors, tied ranks were handled wrongly, and the sentence on what the model retires had left out the lead on the AI's steps. The revisions passed at 94 and 96.

## Standing prediction

This is the researcher model's draft. It is not yet a commitment by anyone.

1. *The door.* On 1 December 2027, run the queries m1_independent_solo and m1_university of `analysis/queries.py` with their range of years extended to 2026. Sole-author independent articles of 2026 will number at least 1.5 per 1,000 university articles. Constant growth from 2015–2022 gives 0.99 for 2026, and 2025 was 1.42. A value under 1.2 would mean the 2025 jump did not last.
2. *The lead.* In the first study that gives the same AI to people of two skill levels and reports their outputs with the AI, the AI's time on its steps and each person's time on the steps left, the lead in those outputs will lie between 1 and the lead on the steps left, nearer the second the faster the AI (`leadAfter_eq_weighted`). A lead outside that range, under equal access, counts against the use of claim 1.

`[AUTHOR NEEDED]` Whether the author commits to these forecasts or to changed ones, and the check date.

`[AUTHOR NEEDED]` A public place for counterexamples. The repository's issue page would serve if the author agrees.

## Accountability

**The author decided** the question, the kinds of evidence (a small formal model checked in Lean, and public publication data with a notebook), which model writes and which reviews, the pass mark of 90, and the stop after five failed revisions.

**The researcher model**, Claude Fable 5.2 at maximum effort, did the rest: the predictions, the model and its proofs, the queries, the analysis, the figures and this text. On its own it added the tests and look-ups that the analysis plan records as amendments. It followed two procedures from the library of [Kassis26], one for scientific writing and one for figures.

**The reviewer model**, Gemini 4 Neon at xhigh effort, reached through OpenRouter and run by OpenCode, read each section in a fresh session with read-only tools and gave a score. It could run the Lean build. It could not run the notebook or reach the web. Its reviews are in `reviews/`, one file a round, never edited.

**What verified each claim.** Lean checks every proof when the build runs, and `lean/Audit.lean` fails the build on an unfinished proof or an added axiom. The reviewer was given the exact statement of each cited theorem, to set beside the sentence that names it. The notebook recomputes the data claims from the saved answers, and the reviewer was given its outputs. A script looks up every quoted passage in the saved text of its source.

**No person has tested these claims.** The loop ran without a person in it.

`[AUTHOR NEEDED]` The author's own check of any claim, with its date, if the author makes one.

## Reproduction

The mathematics, from the root of the repository:

```
cd lean && lake exe cache get && lake build
```

It needs elan, which installs the Lean version pinned in `lean/lean-toolchain`. The first command downloads Mathlib's compiled files. The build then takes about half a minute and prints the axioms behind every theorem named here.

The data and Figures 1 to 3, with Python 3.14:

```
pip install -r analysis/requirements.txt
cd analysis && jupyter nbconvert --to notebook --execute --inplace analysis.ipynb
```

It takes about ten seconds on a laptop processor (Intel Core i7-1280P) and needs no GPU. The notebook reads the saved answers under `analysis/data/` and asks the database two questions again as a check, which `LIVE=0` skips. It rewrites its own outputs and the three figures in `analysis/figures/`.

## Appendix: the model predictions and their theorems

*This section and the next two go after part 12 of the write-up and are outside its word budget.*

A1 is `leadAfter_zero`. A2 is `lead_widens_iff` and `lead_narrows_iff`, with `lead_same_iff` for the case of no change. A3 is `lead_widens_iff_of_machine_time` and `lead_widens_of_less_machine_time`. A4 is `leadAfter_eq_one_of_left_eq`. A5 is `gap_widens_while_lead_narrows`. A6 is `entry_ignores_taken` and `door_opens_and_lead_widens`. A7 is `unequal_access_makes_a_lead`. A8 as stated is refuted by `quality_ratio_can_widen`, and holds with one more hypothesis as `quality_ratio_never_widens`.

## Appendix: predictions about the loop itself

From `records/predictions.md`, like the others.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| C1: the reviewer marks a sentence wrong for saying more than its anchor | at least once | Held, in the first review. |
| C2: every section passes review within three rounds | three | Held so far. The plan passed in two rounds, the model in one, the data in two and the attempts to break it in two. This part was in its second round when this was written. |
| C3: the reviewer's credit runs out before the write-up is reviewed | it does | Open. The credit had lasted through eight reviews when this part went to its second. |

## Appendix: fetching the data afresh

The saved answers are the record the notebook reads, and a query whose answer is saved is not sent again. To fetch everything afresh, delete `analysis/data/raw/`, and `analysis/data/big/` if the cohort draws were run on that machine before, since they keep their pages there. Then run `python3 analysis/openalex.py run all` and `python3 analysis/openalex.py run followups`, then `python3 analysis/cohorts.py` three times, with the argument m5, then m6, then m6b. All of it fits in the 1,000 credits a day that the database allows without a key. The database keeps taking in records, so fresh counts can differ from the saved ones. The notebook's check reports the difference for two of the queries.
