module

public import AmplifyOrEqualize.Pay

/-!
# The write-up's two pairs, in pay

The numbers of the write-up's examples, put through the theorems of `Pay.lean`.

* The first pair (the expert needs 6 and 2, the newcomer 120 and 9; the lead falls from 129/8
  to 9/2) under a fixed budget (`example_fixed_budget`), under elastic demand
  (`example_elastic`) and under inelastic demand (`example_inelastic`).
* The second pair (4 and 1 against 4 and 4; the lead widens from 8/5 to 4) under a fixed budget
  (`example_amplifying_pay`).
* The direction of the lead does not fix the direction of pay: the lead can narrow while the
  expert's pay rises (`lead_narrows_pay_rises`), and widen while it falls
  (`lead_widens_pay_falls`).
-/

@[expose] public section

namespace AmplifyOrEqualize

/-- The expert of the write-up's first pair becomes four times as fast. -/
theorem example_speedup : speedup 0 exampleExpert = 4 := by
  norm_num [speedup, exampleExpert, Person.timeBefore, Person.timeAfter]

/-- The first pair under a fixed budget. With one newcomer per expert an expert's pay is
multiplied by 9/11, and with 4.5 newcomers per expert by 1/2. -/
theorem example_fixed_budget {M E : ℝ} (hM : 0 < M) (hE : 0 < E) :
    pay M E E (exampleExpert.timeAfter 0) (exampleNewcomer.timeAfter 0) /
        pay M E 0 exampleExpert.timeBefore exampleNewcomer.timeBefore = 9 / 11 ∧
      pay M E (9 / 2 * E) (exampleExpert.timeAfter 0) (exampleNewcomer.timeAfter 0) /
        pay M E 0 exampleExpert.timeBefore exampleNewcomer.timeBefore = 1 / 2 := by
  have hL : leadAfter 0 exampleExpert exampleNewcomer = 9 / 2 := example_numbers.2.2.2.2.1
  refine ⟨?_, ?_⟩
  · rw [fixed_budget_door hM hE hE.le le_rfl, hL, div_self hE.ne']
    norm_num
  · rw [fixed_budget_door hM hE (by positivity) le_rfl, hL, mul_div_assoc, div_self hE.ne']
    norm_num

/-- The first pair when demand has elasticity 2. With no newcomers an expert's pay doubles. With
13.5 newcomers per expert it is unchanged. -/
theorem example_elastic {A E : ℝ} (hA : 0 < A) (hE : 0 < E) :
    payAt A 2 E 0 (exampleExpert.timeAfter 0) (exampleNewcomer.timeAfter 0) /
        payAt A 2 E 0 exampleExpert.timeBefore exampleNewcomer.timeBefore = 2 ∧
      payAt A 2 E (27 / 2 * E) (exampleExpert.timeAfter 0) (exampleNewcomer.timeAfter 0) /
        payAt A 2 E 0 exampleExpert.timeBefore exampleNewcomer.timeBefore = 1 := by
  have hL : leadAfter 0 exampleExpert exampleNewcomer = 9 / 2 := example_numbers.2.2.2.2.1
  have h4 : (4 : ℝ) ^ ((2 : ℝ) - 1) = 4 := by norm_num
  have hsqrt : (4 : ℝ) ^ ((1 : ℝ) / 2) = 2 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num
  refine ⟨?_, ?_⟩
  · rw [expert_pay_change_door hA (by norm_num) hE le_rfl le_rfl, example_speedup, h4]
    simp only [zero_div, add_zero, div_one]
    exact hsqrt
  · rw [expert_pay_change_door hA (by norm_num) hE (by positivity) le_rfl, example_speedup, h4,
      hL, mul_div_assoc, div_self hE.ne']
    norm_num

/-- The first pair when demand has elasticity 1/2. With no newcomers an expert's pay is divided
by four: the expert is four times as fast and the buyers want only twice the results at a
quarter of the price. -/
theorem example_inelastic {A E : ℝ} (hA : 0 < A) (hE : 0 < E) :
    payAt A (1 / 2) E 0 (exampleExpert.timeAfter 0) (exampleNewcomer.timeAfter 0) /
        payAt A (1 / 2) E 0 exampleExpert.timeBefore exampleNewcomer.timeBefore = 1 / 4 := by
  have h4 : (4 : ℝ) ^ ((1 : ℝ) / 2 - 1) = 1 / 2 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num),
      show (2 : ℝ) * (1 / 2 - 1) = -1 by norm_num, Real.rpow_neg_one]
    norm_num
  rw [expert_pay_change_door hA (by norm_num) hE le_rfl le_rfl, example_speedup, h4]
  simp only [zero_div, add_zero, div_one]
  rw [show (1 : ℝ) / (1 / 2) = 2 by norm_num, Real.rpow_two]
  norm_num

/-- The lead narrows and the expert's pay rises. The first pair, with one newcomer per expert and
demand of elasticity 2. -/
theorem lead_narrows_pay_rises :
    ∃ (x y : Person) (A ε E N : ℝ), 0 < A ∧ 0 < ε ∧ 0 < E ∧ 0 < N ∧
      leadAfter 0 x y < leadBefore x y ∧
      payAt A ε E 0 x.timeBefore y.timeBefore < payAt A ε E N (x.timeAfter 0) (y.timeAfter 0) := by
  obtain ⟨-, -, -, h4, h5, -, -⟩ := example_numbers
  refine ⟨exampleExpert, exampleNewcomer, 1, 2, 1, 1, one_pos, two_pos, one_pos, one_pos, ?_, ?_⟩
  · rw [h4, h5]; norm_num
  · rw [expert_pay_rises_iff_door one_pos two_pos one_pos zero_le_one le_rfl, h5, example_speedup]
    norm_num

/-- The lead widens and the expert's pay falls. Under a fixed budget, `x` needs 4 and 1 and `y`
needs 4 and 8, with a time budget of 10. Before, `y` cannot contribute. With the AI `y` gets in,
the lead of `x` over `y` widens from 2.4 to 8, and with one `y` per `x` the pay of `x` is
multiplied by 8/9. -/
theorem lead_widens_pay_falls :
    ∃ (x y : Person) (B M E N : ℝ), 0 < M ∧ 0 < E ∧ 0 < N ∧
      contributesBefore B x ∧ ¬ contributesBefore B y ∧ contributesAfter B 0 y ∧
      leadBefore x y < leadAfter 0 x y ∧
      pay M E N (x.timeAfter 0) (y.timeAfter 0) < pay M E 0 x.timeBefore y.timeBefore := by
  refine ⟨⟨4, 1, by norm_num, by norm_num⟩, ⟨4, 8, by norm_num, by norm_num⟩, 10, 1, 1, 1,
    one_pos, one_pos, one_pos, ?_, ?_, ?_, ?_, ?_⟩ <;>
    norm_num [contributesBefore, contributesAfter, leadBefore, leadAfter, pay, results,
      Person.timeBefore, Person.timeAfter]

/-- The second pair of the write-up, the one whose lead widens from 8/5 to 4, under a fixed
budget with one newcomer per expert, both contributing before and after. The expert's pay is
multiplied by 13/10 and the newcomer's by 13/25. -/
theorem example_amplifying_pay {M E : ℝ} (hM : 0 < M) (hE : 0 < E) :
    pay M E E (exampleQuick.timeAfter 0) (exampleSlow.timeAfter 0) /
        pay M E E exampleQuick.timeBefore exampleSlow.timeBefore = 13 / 10 ∧
      pay M E E (exampleSlow.timeAfter 0) (exampleQuick.timeAfter 0) /
        pay M E E exampleSlow.timeBefore exampleQuick.timeBefore = 13 / 25 := by
  obtain ⟨-, -, h3, h4⟩ := example_amplifying_numbers
  refine ⟨?_, ?_⟩
  · rw [fixed_budget_both_in hM hE hE.le le_rfl, h3, h4, div_self hE.ne']
    norm_num
  · rw [newcomer_fixed_budget_both_in hM hE hE le_rfl, h3, h4, div_self hE.ne']
    norm_num

end AmplifyOrEqualize
