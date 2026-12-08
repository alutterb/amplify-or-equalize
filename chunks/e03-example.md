# One open problem, step by step

*Chunk e03. Part 4 of the write-up, last third.*

## The difficulty

The two pairs so far are invented. The author asked for a real open problem: why did some massive galaxies stop forming stars within the first two billion years after the Big Bang? Our issue was that nobody has timed a newcomer on any step of that work, so the example can ground one side of the comparison and not the other.

The problem is open because the galaxies are there and the models do not make enough of them. Since 2022 the James Webb Space Telescope (JWST) has confirmed several from their spectra, one of them "just 1.25 billion years after the Big Bang" [Carnall23]. Two simulations produce too few, "by up to ∼ 2 dex" [Weller25], which is about a hundred times.

## The key insight

The key insight was to take one result, split it where its output can be handed over, and ground the established researcher's side in published dates. A result here is one paper that tests an explanation against the spectrum of such a galaxy. The skill gap is then two gaps, one on the tools and one on judgment, and the AI of the premise removes the first.

The researcher's column of the table rests on three assumptions. Four discovery papers were first posted 71, 374, at most 38 and 42 days after their observation [Carnall23] [Glazebrook24] [deGraaff25] [Weibel25]. We take 2 months from data to posted paper, and let a team's calendar time stand for its lead author's working time (A1). No source splits those months, so 1.5 for the work and 0.5 for checking is our choice (A2). Posing the question costs what writing one proposal costs, 116 hours for the lead author in a survey of grant proposals [vonHippel15]. At 160 hours a month that is 0.725 months, and we take 0.75 (A3).

We found no measurement of a newcomer's time on any step. So the newcomer is the researcher's time multiplied, by one multiple on the steps the AI takes and another on the steps it leaves: 20 and 5 if the tools are the barrier, 10 and 10 if even, 5 and 20 if judgment is. The three scenarios were fixed before any lead was computed from these inputs (an earlier trial used different numbers).

| Months for one paper | Researcher | Newcomer, if the tools are the barrier | If even | If judgment is the barrier |
| --- | --- | --- | --- | --- |
| Pose the question and design the observation | 0.75 | 3.75 | 7.5 | 15 |
| Reduce the spectrum, infer the history of star formation, compare with simulations, write | 1.5 | 30 | 15 | 7.5 |
| Check the answer | 0.5 | 2.5 | 5 | 10 |
| All of it, before the AI | 2.75 | 36.25 | 27.5 | 32.5 |
| What is left with the AI: posing and checking | 1.25 | 6.25 | 12.5 | 25 |
| The researcher's lead, before and with the AI | | 13.2 to 5 | 10 to 10 | 11.8 to 20 |

The second row is what the AI takes under the premise: the steps whose output can be handed over (A4). Today that holds in part. Reduced spectra from JWST's public programs are already published, by people [DJA]. One AI system interprets multi-band observations of galaxies with what its authors call "near-human proficiency" in reasoning about their physical scenarios [Mephisto24]. But on a test of redoing whole astrophysics papers "even the best-performing language models score under 20%" [ReplicationBench25]. Checking stays with the person because the inferred history depends on choices the data cannot settle: "The assumed SFH prior influences the star formation rate at early times, where spectral diagnostic power is limited" [Nanayakkara25], where SFH is the history of star formation.

Before the AI the three newcomers look alike: two to three years for a paper, and a lead of 10 to 13 for the researcher. With an AI that takes no time they come apart. The lead becomes the multiple on posing and checking (`leadAfter_zero`, `galaxy_scenarios`), and it narrows exactly when the newcomer was further behind on the tools than on the judgment (`lead_narrows_iff`). The researcher becomes 2.2 times as fast in every scenario.

## What it implies for pay

Three things carry over to the author's question.

The first is the exchange rate. On the salaries of [NSCG23], physical scientists with a doctorate earn 1.70 times those with a bachelor's degree, a margin of 0.32 to 0.57. Under a fixed budget and an AI that takes no time, with newcomers who could not contribute before, the career then absorbs 1.6 to 2.8 of them per expert if the tools are the barrier, and 6.4 to 11.4 if judgment is (`career_repays_fixed_budget_door_zero_iff`). The comparison nobody has measured moves the answer four times over. The newcomer's own side is plainer. Paid at the researchers' price from the same fixed budget, with the number of experts and the bachelor's salary unchanged, a newcomer would earn at most 1.70 divided by the lead, which is 0.34, 0.17 or 0.085 times what a physical scientist with a bachelor's degree earns (`pay_ratio_eq_lead`, `fixed_budget_door`). Even where the door opens to contributing, in all three scenarios it does not open to a living (`newcomer_living_iff`).

The second is that this field has a fixed budget in the literal sense. New data need telescope time. The fourth yearly round had 8,500 hours, asked for about nine times over, and one proposal in 8.6 was accepted [JWSTCycle4TAC]. The contest is open: "Investigators of any nationality or affiliation may submit" [JWSTSubmission], and panels rank the proposals before they see who wrote them, reviewing the team's expertise only for the highest-ranked [JWSTSelection]. So a newcomer's proposal competes for the same hours, and the hours do not grow when papers get cheaper to write.

The third is the track that needs no contest. By default a program's data become public 12 months after they are archived, and the largest programs' at once [JWSTDataRights]. About a third of the papers using JWST data already come from people other than the team that won the time [MASTImpact25]. On that track the premise hands the AI everything between the archive and the manuscript. What is left is choosing a question worth asking and vouching for the answer.

## What the example cannot show

It cannot show the real lead. Every number on the newcomer's side is assumed, and the three scenarios give narrowing, no change and widening by construction. The split of the researcher's two months is assumed too, and the four papers were written in a race: on the older Hubble Space Telescope "a first publication appears within 1.5 yr for 50% of observing programs" [MASTImpact25]. One paper is also not an answer to the problem, which will take many results and better simulations. And by the test quoted above the premise did not hold in this field in late 2025.
