module

public import AmplifyOrEqualize.Pay

/-!
# The worked example: early galaxies that stopped forming stars

The arithmetic of the write-up's worked example. One established researcher and three newcomers,
one for each scenario of how far a newcomer is behind on the two kinds of step. The times are in
months. The researcher's are grounded in the write-up's sources. The newcomers' are assumptions,
and this file checks only what follows from them (`galaxy_scenarios`).
-/

@[expose] public section

namespace AmplifyOrEqualize

/-- The established researcher: 1.5 months on the steps an AI takes over and 1.25 on the steps
it leaves. -/
noncomputable def galaxyExpert : Person := ⟨3 / 2, 5 / 4, by norm_num, by norm_num⟩

/-- A newcomer 20 times slower on the steps the AI takes over and 5 times slower on the rest. -/
noncomputable def galaxyToolsNewcomer : Person := ⟨30, 25 / 4, by norm_num, by norm_num⟩

/-- A newcomer 10 times slower on both kinds of step. -/
noncomputable def galaxyEvenNewcomer : Person := ⟨15, 25 / 2, by norm_num, by norm_num⟩

/-- A newcomer 5 times slower on the steps the AI takes over and 20 times slower on the rest. -/
noncomputable def galaxyJudgmentNewcomer : Person := ⟨15 / 2, 25, by norm_num, by norm_num⟩

/-- The three scenarios with an AI that takes no time. The researcher becomes 2.2 times as fast.
The lead over the first newcomer narrows from 145/11 (about 13.2) to 5, the lead over the second
stays at 10, and the lead over the third widens from 130/11 (about 11.8) to 20. -/
theorem galaxy_scenarios :
    speedup 0 galaxyExpert = 11 / 5 ∧
      leadBefore galaxyExpert galaxyToolsNewcomer = 145 / 11 ∧
      leadAfter 0 galaxyExpert galaxyToolsNewcomer = 5 ∧
      leadBefore galaxyExpert galaxyEvenNewcomer = 10 ∧
      leadAfter 0 galaxyExpert galaxyEvenNewcomer = 10 ∧
      leadBefore galaxyExpert galaxyJudgmentNewcomer = 130 / 11 ∧
      leadAfter 0 galaxyExpert galaxyJudgmentNewcomer = 20 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    norm_num [speedup, galaxyExpert, galaxyToolsNewcomer, galaxyEvenNewcomer,
      galaxyJudgmentNewcomer, leadBefore, leadAfter, Person.timeBefore, Person.timeAfter]

end AmplifyOrEqualize
