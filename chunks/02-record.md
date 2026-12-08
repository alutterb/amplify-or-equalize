# The record: who is getting in

*Chunk 02. Part 4 of the write-up, second half, and the appendix on the measurements.*

## What the record can show

The model turns on two ratios, and we found no study that measures them for research. The public record of publications can show something narrower: whether more people outside institutions are publishing, which is the door, and whether their work is cited, which is reach. We put the questions to the database OpenAlex [OpenAlexDocs] on 8 December 2026. Everything below is description. By *the tools* we mean the chat models that followed "the release of ChatGPT in November 2022" [Kobak25], and we compare 2018–2019 with 2024–2025. Our counts end in 2025, and the premise came nearest to holding after that, since the record of AI work on Erdős's problems dates the first solution it regards as autonomous and nontrivial to January 2026 [ErdosNotable]. So these years cannot test the premise, and a count cannot show what caused a change.

We call an article *independent* when some author's printed affiliation contains the words *independent researcher*, and *university* when at least one author is at an institution the database classes as education. The label is one people choose for themselves, and we cannot say what share of people outside institutions use it. The analysis plan and its predictions were committed before any query that returned counts (`analysis/plan.md`). Each later addition is dated there as an amendment, and we say below which numbers come from one. The notebook `analysis/analysis.ipynb` recomputes every number here from the saved answers.

## The door was already opening

Independent articles numbered 697 in 2015 and 14,397 in 2025. Per 1,000 university articles that is 0.29 and 2.98 (measurement M1). We had predicted that the rate in 2024–2025 would be at least 1.5 times the rate in 2018–2019, and that it would sit above a straight line fitted to 2015–2022. Both held, and the later rate was 4.06 times the earlier one.

Both tests turned out to be too easy. The rate grew by about 26% a year from 2015 to 2022, and a series that simply keeps that pace passes both. So after seeing the data we added a third test, which extends that constant growth to 2024 and 2025. It gives 2.41 and 3.04, and we observed 2.33 and 2.98. The total kept its earlier pace through 2023 to 2025 and did not speed up once the tools arrived (Figure 2).

![Independent articles per 1,000 university articles by year, with lines of constant growth: the total stays on its line, the sole-author articles rise above theirs in 2025.](../analysis/figures/fig2-door.png)

*Figure 2. Solid lines are the counts. Each dashed line is growth at a constant yearly rate, fitted to 2015–2022 and extended.*

## In 2025 the sole-author articles doubled, and about half of their authors were new

One part of the total did leave its trend. Independent articles with a single author went from 2,974 in 2024 to 6,872 in 2025, which is 2.3 times as many. From 2015 to 2022 their rate had grown about 19% a year, and the 2024 value sat on that line. Sole-author university articles grew 12% that year, and all sole-author articles 27% (look-up F3). One repository, Zenodo, holds 998 of the 2025 articles against 52 the year before, and its whole intake into the database swings from year to year (F1, F2). Outside it the count still doubled.

Are these new people? We drew 500 sole-author independent articles from 2019 and 500 from 2025 and read each author's record of works by year (M6). Among authors with a profile in the database, 23% had no work in any earlier year in the 2019 sample (106 of 470), and 47% in the 2025 sample (178 of 378). Resampling gives 19% to 26% and 42% to 52%. We had predicted a rise. Part of a rise like this could come from the database itself, if it more often leaves a recent paper without a profile or opens a fresh one for it. In the 2025 sample 122 of the 500 articles had no author profile, against 30 in 2019. So after seeing the result we drew the same samples for sole-author university articles, and there the share went from 15% to 25%. The rise is about 25 points among independent authors against 10 in the control.

Many of these newcomers publish a lot at once. In the 2025 sample 24% of them have five or more works in that same year, against 3% in 2019. In the control it is 7% against 3%. The record does not show what brought them in.

## Their writing and their citations

For writing help we counted abstracts that contain at least one of ten words language models overuse, taken from the lists in [Kobak25] (M2). Among independent articles the share went from 1.7% in 2018–2019 to 9.7% in 2024–2025, and among university articles from 0.7% to 4.6%. We had predicted the independent share would be the higher one in 2024–2025. It is, and it was also higher before the tools. The count is "only a lower bound" [Kobak25] on use of the tools.

For reach we used the share of a group's articles that are in the top tenth by citations among works of the same type, year and subfield [OpenAlexDocs]. For independent articles it was between 19% and 21% from 2018 to 2023, above the 14% to 16% of university articles. Then it was 25.8% in 2024 and 12.5% in 2025 (Figure 3). The values for the last two years will still move, because citations are counted through the third year after publication.

The 2024 jump sits in sixteen journals. Each has at least 20 independent articles that year with at least half of them in the top tenth. Together they hold 14% of the year's independent articles and 48% of those with a marker word, and without them the year's figure is 17.6%. The rule that picks these journals was chosen after seeing the lists, and we do not know how those citation rates arose. They mean that for this group a handful of journals can move the citation numbers, so we cannot read reach from them. Our registered comparison was independent over all articles, lower in 2024–2025 than in 2018–2019. It held, 1.88 against 2.07, and for the same reason it tells us nothing.

![By year: the share of abstracts with a marker word, and the share of articles in the top tenth by citations, for independent and university articles. Both peak for independent articles in 2024.](../analysis/figures/fig3-marker-and-reach.png)

*Figure 3. Both 2024 peaks of the independent group sit largely in the sixteen journals described in the text.*

## Among people already publishing, no change we could detect

Did the tools favour the most published? We drew two cohorts of authors, from random articles of 2019 and of 2013, and cut each into thirds by the number of earlier works. A third's growth is its works per year in the fifth and sixth years after, divided by its works per year in the first three (M5). For the 2019 cohort the later years are 2024–2025. R is the growth of the top third over the growth of the bottom third in the 2019 cohort, divided by the same in the 2013 cohort. It came out at 1.11, and 95% of 2,000 resamples of the authors within each third fall between 0.64 and 1.87. Our prediction that R would lie between 0.85 and 1.15 held at the point estimate, but an interval that wide cannot tell an amplifier from an equalizer of that size.

We had also planned a comparison across fields (M3). Only three fields have enough independent articles in both periods, so the registered rank correlation says nothing.

## Appendix: details of the measurements

*This section goes after part 12 of the write-up and is outside its word budget.*

**The door under two other definitions (M1).** Both were registered. With *independent scholar* added to the phrase, the later rate is 3.17 times the earlier one and the rate grew 19% a year from 2015 to 2022. Constant growth gives 2.64 and 3.15 for 2024 and 2025, and we observed 2.73 and 3.37. Counting journal articles only, the later rate is 3.87 times the earlier one. Constant growth gives 2.39 and 3.02, and we observed 2.32 and 2.72. So under these definitions the last two years are within 10% of constant growth, above it in one case and below it in the other.

**The sixteen journals (look-up F1).** The rule is a journal with at least 20 independent articles in 2024, of which at least half are in the top tenth by citations. In twelve of the sixteen the share is above 70%, and in seven it is above 80%. Together they hold 1,423 articles. The same rule finds three journals in 2023 and four in 2025, with 1.2% and 1.3% of those years' independent articles. With four other pairs of thresholds the 2024 figure without the selected journals is between 17.6% and 19.7%. The notebook lists the journals.

**The cohorts (M5).** For each cohort we drew 3,000 random articles of its year and picked one author with a profile from each. After dropping repeats and authors with more than 500 earlier works, the 2019 cohort has 2,800 authors and the 2013 cohort 2,826. Growth was 0.72, 1.01 and 0.77 for the bottom, middle and top thirds of the 2019 cohort, and 0.83, 1.04 and 0.80 for the 2013 cohort. With the middle third in place of the bottom third, R is 0.99, and 95% of resamples fall between 0.77 and 1.26. A check added after seeing the result uses a share in place of a mean. The share still publishing in the later years is 86% for the top third of the 2019 cohort and 88% for the top third of the 2013 cohort, and 29% for both bottom thirds.

**The fields (M3).** Three fields have at least 200 independent articles in both periods. With the minimum lowered to 100, a choice made after seeing the result, twelve fields do. Across them the rank correlation between a field's rise in the door and its rise in marker words is +0.24, and 95% of resamples of the fields fall between −0.40 and +0.90.

**Marker words by year (M2).** The independent share was 7.5% in 2023, 15.5% in 2024 and 5.7% in 2025. The university share was 1.8%, 4.9% and 4.4%.
