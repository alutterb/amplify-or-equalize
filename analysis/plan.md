# Analysis plan

Written on 8 December 2026, before any query that returns data. The commit that adds this file is the dated record. Up to that commit the only calls made to the database were free ones that return no counts of papers: the documentation pages, three author records and one work record looked up by identifier to see how the fields are laid out, and the query checker, which says whether a query is valid and what it costs.

The predictions these measurements test are D1 to D6 in `records/predictions.md`, committed earlier. This file fixes the queries, the statistics and the thresholds. A change made after a run is added at the end under "Amendments", with its date and reason, and the write-up reports it.

## What the data can and cannot say

The model in `lean/` separates three things an AI can do to the standing of two people: change the lead (the ratio of their outputs), change the gap (the difference), and open the door (let in someone who could not contribute). The publication record lets us look for the door and for a change in the lead among people already publishing. It also lets us look at reach, meaning how much a group's papers are cited, which the model does not cover.

Everything here is a description of counts in one database. None of it is an experiment, and none of it identifies an effect of AI. The years 2023 to 2025 are also years in which the models did not meet the premise of the question (that they can solve hard research questions). They took over writing, coding and searching, so the data bear on the mechanism with those steps taken, not on the premise.

## The database and its limits

OpenAlex, queried over its public interface without a key and without an email address, on its default corpus. Without a key the allowance is 1,000 credits a day. A filtered count costs 1 credit and a count that searches text costs 10. Every response is saved under `analysis/data/raw/` with the query that produced it, and the notebook computes every reported number from those saved files.

Known limits, stated before looking:

- The count of works for recent years still grows as records arrive. 2025 is treated as complete enough to use and 2026 is left out.
- "Independent researcher" is a phrase an author prints as their affiliation. It is in English, it is self-described, and it misses people outside institutions who print nothing or something else.
- The match from affiliation text to institutions is imperfect, and its software changed in September 2026 for all years at once.
- Author profiles are built by software that sometimes merges two people or splits one.
- Coverage of journals and repositories changes over time, and a change in what is indexed can look like a change in who publishes.

## Groups

- **Independent**: articles where some author's printed affiliation contains the phrase "independent researcher".
- **University**: articles with at least one author at an institution of type `education`.
- **All**: all articles.

"Articles" means works of type `article`. Years are publication years, 2015 to 2025. The two periods compared are 2018–2019 (before) and 2024–2025 (after). 2020 to 2023 are shown and not used in the comparisons: they hold the pandemic and the first year of the tools.

## Measurements

Each query is written in the database's query language and is given exactly in `analysis/queries.py`.

**M0. Who publishes, by kind of institution.** Count of articles by year and institution type, reported per 1,000 of the year's articles. An article with authors at two kinds of institution counts for both. Descriptive, no prediction.

**M1. The door (prediction D1).** r(year) = 1000 × Independent(year) / University(year).

- Test 1: mean of r over 2024–2025 divided by mean of r over 2018–2019. D1 holds if the quotient is at least 1.5.
- Test 2: fit a straight line to r over 2015–2022 by least squares, extend it to 2024 and 2025. D1's second part holds if the observed r is above the line in both years.
- Three variants, reported beside the main series whatever they show: the phrase list widened to "independent researcher" or "independent scholar"; Independent restricted to articles with exactly one author; both groups restricted to works whose source is a journal.

**M2. Who uses the writing help (prediction D2).** For each group and year, the share of articles with an abstract whose abstract contains at least one of ten words, searched exactly as written: delve, delves, delved, delving, underscores, showcasing, intricate, meticulously, pivotal, realm. The words are the ones named in the passage of [Kobak25] quoted in the ledger, plus the other forms of the first. D2 holds if, for 2024–2025 pooled, the Independent share is above the University share. We also report the change in each share from 2018–2019.

**M3. Across fields (prediction D3).** M1 and M2 by the database's 26 fields. For each field: the quotient of test 1, and the change in the Independent marker share from 2018–2019 to 2024–2025. Fields with fewer than 200 Independent articles in either period are left out. D3 holds if Spearman's rank correlation between the two across the remaining fields is positive. We report the correlation, the number of fields and a 95% interval from 2,000 bootstrap resamples of fields. With at most 26 points this is a weak test, and the write-up says so.

**M4. Reach (prediction D4).** For each year, the percentage of Independent articles that the database flags as in the top tenth by citations for their type, year and subfield, divided by the same percentage for All. D4 holds if the mean of this quotient over 2024–2025 is below its mean over 2018–2019. A work published in 2025 has had under two years to be cited, and the flag compares it only with works of the same year. We report the yearly series so the reader can see how much it moves in years where nothing changed.

**M5. Inside: people already publishing (prediction D5).** Two cohorts of authors.

- Draw 3,000 articles at random from those published in the cohort year t. From each, pick one author at random among those with an author profile. Drop repeats. Read each author's count of works in every year from their profile. Every random draw in this plan uses the seed 20261208, in the database's sampler and in the code.
- Cohort A: t = 2019, baseline 2020–2022, after 2024–2025. Cohort B: t = 2013, baseline 2014–2016, after 2018–2019. Cohort A's "after" lies in the years of the tools and cohort B's does not.
- Prior papers: works in years before t. Authors with more than 500 prior papers are dropped as likely merged profiles. The rest are cut into thirds by prior papers within their cohort.
- Growth of a third: its mean works per year in the after window divided by its mean works per year in the baseline window.
- Statistic: R = (growth of the top third / growth of the bottom third) in cohort A, divided by the same in cohort B. R above 1 means the most-published gained more in the years of the tools than the same comparison showed six years earlier. R below 1 means the least-published gained more.
- D5 holds if R lies between 0.85 and 1.15. Its second part concerns R below 0.85. A 95% interval comes from 2,000 bootstrap resamples of authors within each cohort and third.
- If the bottom third has fewer than 0.2 works per author per year in a baseline window, growth for that third is too noisy to divide by, and we report the comparison of the top third with the middle third and say so.

**M6. Is the door new people? (added in this plan; no earlier prediction).** M1 counts papers, and more papers could come from the same people. Draw 500 articles at random from Independent articles with exactly one author, for 2019 and again for 2025. Read the author's profile. A *newcomer* is an author with no work in any year before the article's year. Report the newcomer share in each year with a 95% interval, counting authors with no profile separately. Prediction, made now: the newcomer share is higher in 2025 than in 2019. Confidence 60%.

**D6.** Already settled before this plan, by the free calls above: the interface answers without a key or an email, within 1,000 credits a day. This is noted here because it was learned before any data came back.

## Order of work

The riskiest step is M1: whether papers from people outside institutions can be counted at all, in numbers large enough and on a trend steady enough before 2023 that a change would show. It is run first, with M0, at a cost of 12 credits. If the yearly Independent count is below 500 in any year from 2015 to 2022, or the interface refuses, the data are reported as description only and the write-up's claims fall back to the model and the published studies. That fallback is stated in the plan chunk.

Then M2, M3 and M4 (about 100 credits), then M5 and M6 (about 250 credits).

## What we will not do

- Read a rise after 2022 as caused by AI. The line fitted to 2015–2022 says what a steady trend would give, and other things also changed in those years.
- Add a measurement after seeing results without marking it as added afterwards.
- Drop a measurement because it came out against the model.

## Amendments

**8 December 2026, after the first run of M1 (its main series and M0), before any other query.** The rate r did not rise by steady amounts from 2015 to 2022. It rose by a steady proportion, about 26% a year. Tests 1 and 2 of M1 are easy to pass on such a series whether or not anything changed in 2023, and both passed. We add a third test, and say here that it was added after seeing the main series.

- Test 3 of M1: fit a straight line to the logarithm of r over 2015–2022, which is growth at a constant rate, and extend it to 2024 and 2025. The door opened faster in the years of the tools only if the observed r is above that line in both years.
- The same for M3: beside the quotient of test 1, each field also gets the observed mean of r over 2024–2025 divided by what constant growth from 2015–2022 gives for those years. The rank correlation of D3 is reported for both.

`analysis/door.py` computes the three tests. Its output on the first run is `analysis/data/m1_smallest.txt`.

**8 December 2026, after M1's variants, M2, M3 and M4 were run, before M5 and M6.** Three things in the counts were not expected.

- Sole-author Independent articles about doubled from 2024 to 2025, after years of steadier growth.
- The marker share among Independent articles jumped to about 15% in 2024 and fell back to about 6% in 2025.
- In every year the percentage of Independent articles in the top tenth by citations is about twice that of All, and it jumped in 2024.

The third means All is the wrong yardstick for M4. All holds a large number of records that are never cited, so a group of indexed papers with printed affiliations beats it for that reason alone. We keep the registered quotient and add, marked as added after seeing results:

- M4b: the same percentage for University, and the quotient Independent over University.
- F1: Independent articles of 2023, 2024 and 2025 counted by source (the journal or repository), with the percentage in the top tenth, to see whether a few sources account for the jumps. The same count for sole-author articles of 2024 and 2025, and for 2024 articles with a marker word.

F1 is a look-up to explain surprises. It is not a test, and whatever it shows is reported as found afterwards.

**8 December 2026, after F1.** One repository, Zenodo, holds about a seventh of the sole-author Independent articles of 2025 and almost none of 2024. To see whether that is a change in what the database takes in, we add two more look-ups, again not tests:

- F2: all articles in that repository by year, and all articles with no matched institution by year.

**8 December 2026, before M5 and M6 were run.** One addition to M6: for the sampled authors we also report how many works their profile shows in the article's year (the median, and the share with five or more). A newcomer with many papers in a first year is a different thing from a newcomer with one. `analysis/cohorts.py` draws the samples and writes the two tables; the tables hold counts and no author names or identifiers.

**8 December 2026, after M6 was run, before M5.** The newcomer share came out about twice as high in 2025 as in 2019. Part of that could come from the database and not from people: it builds author profiles as papers arrive, and a recent paper is more often left without a profile or put on a fresh one. So we add a control, marked as added after seeing M6:

- M6b: the same draw and the same count for sole-author articles of the University group, 500 for 2019 and 500 for 2025. If the newcomer share rises as much there, the rise in M6 says nothing about independent researchers.

**8 December 2026, after M5 and M6b were run.** Three more look-ups and two extra computations, all added after seeing results and reported as such:

- F3: sole-author articles by year for University and for All, to see whether the doubling of sole-author Independent articles in 2025 is shared by everyone. And the marker share of M2 for sole-author Independent articles by year.
- M3 as registered leaves only three fields, too few for a rank correlation. We also report it with the minimum lowered to 100 Independent articles in 2018–2019, and say that this version was chosen afterwards.
- M5 uses means, and a few profiles with hundreds of works a year move a mean. Beside the registered ratio we report the share of each third with at least one work in the two later years.

**8 December 2026, after every measurement was run. Three corrections to the code and two more computations, none of them a new query.**

- M5. The code had resampled the authors of each whole cohort and cut the resample into thirds again. The plan above says the resampling is within each cohort and third. The code now does that, and the interval for R moved from 0.66–1.93 to 0.64–1.87. We found this ourselves before the chunk on the data was reviewed.
- M6. The draw is of articles, so an author with several articles that year can be drawn more than once, and the code counted each sampled article. The plan speaks of authors. The tables of M6 and M6b now mark a row whose author already appeared in the same year's draw, and the newcomer share is reported both ways: counting every sampled article, and counting each author once. The reviewer found this in the first review of that chunk. The share of newcomers with five or more works in the article's year is a share of sampled articles, and is reported as one.
- M3. The code that ranks values gave tied values different ranks, which made the resampled correlations too high. Tied values now share the mean of their ranks. The correlations are unchanged and their intervals moved. The reviewer found this in the same review.
- M1 with all articles as the denominator, for the main series and for sole-author articles. The share of articles matched to an education institution rose over the years of the trend (M0), so the denominator of the registered rate was itself changing. This is computed from answers already saved and was added after seeing every result.
- The sole-author rate that constant growth from 2015–2022 gives for 2026, printed in the notebook for the draft forecast of the write-up. It extends the fit of test 3 by one year and uses no new data.
