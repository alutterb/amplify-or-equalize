# Predictions for the economics round, written before any search, data query or proof

Written on 8 December 2026, about 17:35 UTC. The commit that adds this file is the dated record. At that commit the repository is the merged write-up of the first round (`paper.md`, commit 99f18c1) and nothing of this round: no Lean file on pay, no new ledger entry, no new data, no chunk.

The question of this round, in the author's words: "lets estimate the potential economic impact on researchers as a profession based on the findings. for example i see the advantage between expert and newcomer shrank from x16 to x4, so to what degree does that impact the conomic viability of being a researcher?" While the round was starting the author added: "let's also use an example open problem and compare the skill gap between researcher vs newcomer. One such question could be "Why did somme massive galaxies stop forming stars within the first two billion years after the Big Bang?""

The writer is a language model whose training data ends around the middle of 2026. Before writing this file it had read its instructions, the claim-first format, a note on the author's writing voice, a note on why model reviewers over-demand, Nicholas Carlini's essay "How to win a best paper award" (from the copy the first round saved), and this repository as merged: `paper.md`, the Lean files, the analysis plan, the records, the source ledger and the review scripts. It had also read a note from the first round's delivery, which reports a live count made that day: 21,099 sole-author independent articles dated 2026 against 4,829,234 university articles. It had skimmed the write-up of the earlier loop on how research should be evaluated. In this round it had not run a web search, opened any paper, queried any database, or written or compiled a line of Lean. Everything below about published work and public statistics is recalled from training, which is why it can be wrong. Each item says what the writer already knew, because a forecast of something already known is not a forecast.

A prediction that turns out wrong stays in this file, and the write-up reports it as a miss.

## The answer we expect

The fall of an expert's lead from 16.1-fold to 4.5-fold does not by itself change what the expert earns. A lead is a ratio between two people. A living is a level. We expect that once pay is written as what funders spend on research times a person's share of the results, the expert's pay moves with two things the lead does not contain: whether more is spent on research when results get cheaper, and how many newcomers come through the door to share it. The lead on the steps left then acts as an exchange rate, the number of newcomers who add up to one expert. The lead before the AI should drop out whenever the newcomers were outside the door before, which is the case in pair A.

We expect the measured inputs to say that so far almost nothing has moved: newcomers supply well under 1% of articles, and studies of pay find no effect yet. We expect the estimate under the author's premise to be a wide range, set mostly by how research spending responds to cheaper results, which nobody has measured for this case. On training we expect a threshold: a research career repays its training while the lead on the steps left is above a number near 1.2, far below 4.5.

For the worked example we expect the opposite of the Erdős case of `paper.md`. An answer to why early massive galaxies stopped forming stars cannot be checked by a machine. It is checked with new telescope data and by people who know what can go wrong in the measurement. So we expect the lead on the steps left to be large there, and the door to open only for work on data already public.

## A. The model, as first stated

The setting of `paper.md` stays: a result costs a person their time on the steps the AI takes plus their time on the steps it leaves, and with the AI the first part is machine time, the same for everyone. Output is results per unit of time. We add: a result sells at one price for everyone, a person's pay per unit of time is that price times their output, and the price is what funders spend per unit of time (the budget) divided by all results produced. There are E experts like x and N newcomers like y, and n = N/E. Write L0 for x's lead over y before the AI and L1 for it after, and g for x's own speed-up, their time for a result before divided by after. We predict each statement can be proved in Lean 4 with Mathlib. If one has to change, the decision log will say how.

- **E1.** At one price, the ratio of two contributing people's pay is their lead. Confidence 95%.
- **E2.** A fixed budget, with the newcomers outside the door before and inside after. The expert's pay after, divided by before, is 1/(1 + n/L1). The expert's own speed-up g cancels, and L0 does not appear. Confidence 90%.
- **E3.** A fixed budget, with the same newcomers contributing before and after. The expert's pay changes by (1 + n/L0)/(1 + n/L1). It falls exactly when the lead narrows, and never below the fraction L1/L0 of what it was. The newcomer's pay changes by (n + L0)/(n + L1). Confidence 85%.
- **E4.** Let spending respond to price with a constant elasticity ε > 0: when a result gets 1% cheaper, ε% more results are bought. In the case of E2 the expert's pay changes by g^(1 − 1/ε) × (1 + n/L1)^(−1/ε). With no newcomers it rises exactly when ε > 1. With ε = 1 it is E2. Confidence 80%. This is the statement most likely to need a change of form.
- **E5.** The direction of the lead does not fix the direction of pay. There are numbers where the lead narrows and the expert's pay rises, and numbers where the lead widens and the expert's pay falls. Confidence 90%.
- **E6.** Jobs. If an expert's pay is held where it was by what experts can earn elsewhere, and no newcomer is paid, the number of expert jobs changes by g^(ε − 1): more jobs exactly when ε > 1, and no change under a fixed budget. Confidence 75%.
- **E7.** Training. Let training multiply a person's pay by L, let a trainee earn the share s of untrained pay, and let V_T and V_W be the value of one unit of pay a year over the training years and over the working years after. The trained career repays exactly when L ≥ 1 + (1 − s) V_T / V_W. With no discounting and s = 0, for T years of training in a career of C years, that is L ≥ C/(C − T). When the trained and the untrained sell results at one price, the price does not enter. Confidence 90%.
- **E8.** E2 and E7 together. Suppose a trained researcher earned π0 times the pay of the job they would otherwise hold, and that job's pay does not change. Under a fixed budget in the case of E2, the career keeps repaying its training exactly while n/L1 ≤ π0/λ − 1, where λ is the break-even multiple of E7. Confidence 80%.

## B. What the sources will say

Recalled from training and not yet opened in this round.

- **B1.** The latest "Education pays" table of the US Bureau of Labor Statistics will give median weekly earnings for doctoral degree holders between 1.35 and 1.55 times those of bachelor's degree holders. Confidence 80%. *Already known:* we recall $2,278 and $1,543 for 2024.
- **B2.** The Survey of Earned Doctorates will give a median time from starting a doctoral program to the degree between 5.5 and 6.5 years for science and engineering. Confidence 70%.
- **B3.** Studies of how business research spending responds to its cost will put the long-run response near 1 (a 10% fall in cost, about 10% more research), with short-run responses well below 1. We expect Bloom, Griffith and Van Reenen (2002) and Hall and Van Reenen (2000) to say this. Confidence 80%.
- **B4.** Goolsbee (1998) will say that when governments spend more on research, a large part goes into higher pay for scientists and engineers, because their number is slow to change. Confidence 85%.
- **B5.** Humlum and Vestergaard's study of Danish records will report no measurable effect of AI chatbots on earnings or hours in exposed occupations, with intervals that rule out effects above about 1%. Confidence 80%.
- **B6.** Brynjolfsson, Chandar and Chen's payroll study will report a relative fall of about 13% in employment of workers aged 22 to 25 in the occupations most exposed to AI, with older workers steady. Confidence 80%.
- **B7.** Bloom, Jones, Van Reenen and Webb (2020) will say that research effort is rising while research productivity falls, with a figure of about 18 times as many researchers needed for the same progress in chips as in the early 1970s. Confidence 85%.
- **B8.** Stern (2004) will report that scientists accept lower pay, on the order of a quarter less, for jobs that let them do science. Confidence 75%.
- **B9.** We will find at least one paper of 2025 or 2026 that models or estimates what AI does to the pay or employment of scientists in particular. Confidence 60%. We will not find the expert's pay written as a budget share with the two-person lead as the exchange rate (E2 or E3). Confidence 65%.
- **B10.** We will not find a published measurement of how a researcher's time on one result divides among posing the question, solving it and checking the answer. Confidence 70%.
- **B11.** The Survey of Doctorate Recipients for 2023 will count between 1.15 and 1.35 million doctorate holders in science, engineering and health living in the United States, with a median salary for those employed full time between $115,000 and $140,000. Confidence 60% for each.

## D. What the public data will show

The exact tables, queries and thresholds are fixed in an analysis plan committed before each run.

- **D1.** The margin. With US medians for all fields, take π0 from B1 and the break-even multiple λ of E7 for a training of the median length of B2 in a 40-year career. For the four combinations of a discount rate of 0 or 3% a year and a trainee's pay share of 0 or one half, the margin π0/λ − 1 will lie between 0.05 and 0.45. Confidence 65%. *Already known:* with the recalled numbers and no discounting we get about 0.25.
- **D2.** If the tables allow the same comparison by broad field, the margin will be negative in at least one field. Confidence 55%.
- **D3.** Entry so far. Independent articles dated 2026, per 1,000 university articles, as indexed on the day of the query, will number between 5 and 9. Confidence 60%. They will be under 10, that is, under 1% of university articles. Confidence 85%. *Already known:* the sole-author count above, 4.4 per 1,000, which is part of this total.

## G. The worked example

- **G1.** For at least three published papers on massive galaxies that stopped forming stars early, the papers' own dates will show under a year between the telescope observation and the submitted paper. Confidence 75%. *Already known:* we recall one such paper appearing about two months after its data.
- **G2.** We will find no published measurement of how long a newcomer takes on any step of such work, so every newcomer time in the example will be a named assumption. Confidence 85%.
- **G3.** A published test of AI agents on reproducing astrophysics papers will report success well under half, so the author's premise does not hold today for this problem. Confidence 75%. *Already known:* we recall one benchmark with scores under 20%.
- **G4.** The telescope's own pages will say its data become public after an exclusive period of at most 12 months, so a newcomer has the same archive as an expert. Confidence 90%.
- **G5.** Papers comparing with simulations will say that most current simulations produce too few such galaxies at these early times. Confidence 80%.
- **G6.** A published survey of astronomers will put the time to write one grant proposal near 116 hours for the lead author. Confidence 65%.
- **G7.** With the times we can ground and the assumptions we have to name, the lead on the steps left will come out above 4.5 in the central case, and a hobbyist's budget will cover only work on public data. Confidence 60%. This one is weak, because part of its inputs are our own assumptions.

## C. The loop itself

- **C1.** In at least one review round the reviewer will mark as wrong a sentence that says more than the theorem or source behind it. Confidence 85%. *Already known:* it happened in the first round.
- **C2.** Every chunk will pass within three review rounds. Confidence 60%.
- **C3.** The reviewer's credit will run out at least once before the write-up is reviewed. Confidence 55%. *Already known:* the instructions say the balance may be low.
