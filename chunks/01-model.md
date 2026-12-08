# The model: what the AI takes over and what it leaves

*Chunk 01. Part 4 of the write-up, first half.*

## The difficulty

The question asks whether AI amplifies expertise or equalizes it. Our issue was saying what either word means for two people in a way a number could settle. The studies do not settle it for us. AI help narrowed the difference between stronger and weaker workers in an experiment [NoyZhang23], in a staggered rollout [Brynjolfsson25] and, on tasks the AI handled well, in a second experiment [DellAcqua23]. It widened the difference in a third [Otis24]. If *amplifier* or *equalizer* were a property of the AI alone, these results could not all hold.

## The key insight

The key insight was that a result is made in steps, and an AI takes over some of them and leaves the rest. On the steps it takes over, everyone with access has the same machine. So whatever separated two people on those steps is gone, and they can only differ on the steps they still do by hand.

The model is that and nothing more. One result (a paper, a proof) costs a person some time, and we split the time in two, both positive: the time on the steps the AI will take over, and the time on the steps it leaves (`Person`). Before the AI a result costs the sum. With the AI it costs the machine's time on its steps, which is the same for everyone and is zero or more, plus the person's own time on the steps left. A person's output is results per unit of time.

We compare two people in three ways.

- The **lead** of one person over another is the ratio of their outputs (`leadBefore_eq_output_ratio`, `leadAfter_eq_output_ratio`). Since output is one over time, x's lead over y is y's time divided by x's. The AI *amplifies* expertise for a pair when the lead of the one ahead widens, and *equalizes* when it narrows toward 1.
- The **gap** is the difference of their outputs.
- The **door**: a person *contributes* when one result fits in the time they have, which we call their budget. The AI *opens the door* for someone who could not finish a result before and can now.

How much a group's results are read and cited, their *reach*, is outside the model. The publication data cover citations.

## The lead moves to the steps left

Take an expert x and a newcomer y. Each kind of step has its own lead: how many times longer y needs than x on the steps the AI will take over, and the same on the steps left.

Before the AI, the lead on the whole result is a weighted average of those two, weighted by how x's time divides between the two kinds of step (`leadBefore_eq_weighted`). So it lies between them (`leadBefore_between`). With an AI that takes no time, the lead is exactly the lead on the steps left (`leadAfter_zero`). Hence with such an AI the lead widens exactly when the lead on the steps left is the larger of the two, and narrows exactly when it is the smaller (`lead_widens_iff`, `lead_narrows_iff`). A narrowing lead stays above 1 as long as x is still the faster one on the steps left. If y is faster there, the lead falls below 1 and y is the one ahead.

In shares of time the condition is easier to see. The AI gives each person back the time they were spending on its steps. With an AI that takes no time, the lead of x over y widens exactly when x was the one spending the larger share of their time on those steps (`lead_widens_iff_share`).

Figure 1 shows one pair of each kind. In pair A the expert needs 6 months on the steps the AI will take over and 2 on the rest, and the newcomer needs 120 and 9. The newcomer is 20 times slower on the first kind of step and 4.5 times slower on the second (`example_step_leads`), and about 16 times slower on the whole, 129 months against 8. The AI removes the step where they differed most, and the lead falls to 4.5 (`example_numbers`). In pair B both need 4 months on the steps the AI will take over, and they need 1 and 4 on the rest. Before the AI the lead is 1.6, that is 8 months against 5, because the 4 months they share dilute the difference. The AI removes the shared part and the lead rises to 4 (`example_amplifying_numbers`).

![Two pairs on one axis of leads: in pair A the lead falls from 16.1 to 4.5, in pair B it rises from 1.6 to 4.](../analysis/figures/fig1-model.png)

*Figure 1. The lead before lies between the two step leads. Once an AI that takes no time takes over its steps, the lead moves to the lead on the steps left: down in pair A, up in pair B. The numbers are invented and Lean checks the arithmetic.*

So the same AI, with the same access for both people, equalizes one pair and amplifies another. In the model, *AI is an amplifier* and *AI is an equalizer* are both false as statements about every pair. Which one holds for a given pair, when the AI takes no time, can be read from two ratios.

## The gap and the door

The ratio and the difference can move in opposite directions (`gap_widens_while_lead_narrows`). In pair A the lead falls from about 16 to 4.5, and the gap rises from about 0.12 results a month to about 0.39 (`example_numbers`). Both people got faster and the expert stayed ahead, and a smaller multiple of a much larger output is a larger difference. So on this one pair, someone who counts in proportions sees an equalizer and someone who counts results sees an amplifier.

The door depends on less. With the AI, a person contributes when the machine's time plus their own time on the steps left fits in their budget. Their time on the steps the AI takes over no longer enters. Two people with the same budget who need the same time on the steps left both contribute or neither does (`entry_ignores_taken`), and a person whose steps left exceed their budget cannot contribute however fast the machine is (`not_contributesAfter_of_left_gt`). Give the newcomer of pair A a budget of 24 months. Before the AI one result takes 129 months and the newcomer is out. With the AI it takes 9 and the newcomer is in (`example_numbers`). The door can also open for one person while the lead between two others widens (`door_opens_and_lead_widens`).

The author's second picture, hobbyists forming a collective, is about numbers of people. With the AI, N people like y together produce more than one person like x exactly when N is larger than x's lead over y (`collective_outproduces_iff`). In pair A that is five newcomers, since the lead is 4.5. The count assumes each of them gets through the door. It also assumes they do not repeat each other's results and lose no time coordinating.

## Under the premise

The theorems hold for any split of the work. The premise of the question, that the models can solve hard research questions, says which steps are taken over: the solving. What is left is posing the question and checking the answer. A review of the evidence names the same two skills: "AI helps most when users can pose the right questions and verify the answers" [Bigoni25]. Everything in this section depends on the premise. The theorems above do not.

Read pair A that way, with solving as the 6 and the 120 months. Then both of the author's pictures come true together, on different measures. The newcomer gets in. With an AI fast enough to ignore, the expert's lead narrows, provided newcomers were further behind on solving than on posing and checking (`lead_narrows_iff`). That is what *hard* suggests, and we found no measurement of it. As long as the expert remains the faster one at posing and checking, the lead stays above 1 (`leadAfter_zero`), so the expert still produces more per month, and the gap in results can widen (`lead_narrows_gap_widens_door_opens`).

So under the premise the question turns into how far apart people are on posing and checking, and that is something a field can change. The nearest public case is the record of AI work on Erdős's open problems [TaoWiki]. There the questions were already posed, in a database of problems labeled open [Aletheia26], and a formal proof lets a machine check the argument. The maintainers write "As long as problems and arguments are unambiguous, one can check whether an argument solves a problem" [ErdosCaveats], and they tell someone holding an AI-found proof that "a valid Lean certificate will significantly increase the chance that your solution receives expert attention" [ErdosWhatToDo]. A news report describes one person, "a software engineer, former quant researcher, and a startup founder", who got a full solution from a chat model and "formalized it with a tool called Harmonic" [TechCrunch26].

The same pages mark where expertise is still needed. "Working out what Erdős intended may require some expertise in the subject" [ErdosCaveats], and "it is best if the statement of the result is formalized by a human or a third party rather than by the AI doing the proof" [ErdosWhatToDo]. So posing has not gone away there, since someone still has to work out what the problem means and state it formally.

This is one field and a handful of cases, and the maintainers warn that the problems solved need not have been hard ones, since "Absence of past progress may reflect obscurity rather than difficulty" [ErdosCaveats]. It shows the reading is possible, and that reading is our weakest claim.
