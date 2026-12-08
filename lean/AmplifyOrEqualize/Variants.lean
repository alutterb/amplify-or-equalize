module

public import AmplifyOrEqualize.Steps

/-!
# What changes when an assumption is dropped

`lead_widens_iff` rests on three assumptions: both people face the same machine time, the machine
time is zero, and the times of the steps add up. This file drops each in turn.

* Unequal access. If the two face different machine times, two people of identical skill end up
  apart (`unequal_access_makes_a_lead`).
* Machine time. With a slow machine the lead can narrow although the lead on the steps left is the
  larger one (`machine_time_can_reverse`).
* Steps that multiply. If a result's quality is the product of the qualities of its steps, and the
  AI lifts the quality of its steps to a floor, the ratio of two people's quality never widens
  (`quality_ratio_never_widens`), so the criterion of `lead_widens_iff` fails
  (`product_criterion_fails`). Once the floor is above both people, the ratio is the ratio on
  the steps left (`quality_ratio_of_floor_ge`), as in the model where times add.
-/

@[expose] public section

namespace AmplifyOrEqualize

/-- The lead of `x` over `y` with the AI when `x` faces machine time `mx` and `y` faces `my`. -/
noncomputable def leadAfterAccess (mx my : ℝ) (x y : Person) : ℝ := y.timeAfter my / x.timeAfter mx

/-- With equal machine time this is the lead of `Steps.lean`. -/
theorem leadAfterAccess_self (m : ℝ) (x y : Person) :
    leadAfterAccess m m x y = leadAfter m x y := rfl

/-- Unequal access makes a lead where skill makes none: between two people with the same times,
the one with the faster machine is ahead. -/
theorem unequal_access_makes_a_lead {mx my : ℝ} (hmx : 0 ≤ mx) (h : mx < my) (p : Person) :
    1 < leadAfterAccess mx my p p := by
  have h1 := p.timeAfter_pos hmx
  unfold leadAfterAccess
  rw [one_lt_div h1]
  unfold Person.timeAfter
  linarith

/-- With a slow machine the lead can narrow although the lead on the steps left is larger than the
lead on the steps taken. Here `x` needs 1 and 1, `y` needs 1.5 and 2, and the machine needs 1, as
long as `x` did. The lead falls from 1.75 to 1.5. With a free machine it would rise to 2. -/
theorem machine_time_can_reverse :
    ∃ (x y : Person) (m : ℝ), 0 ≤ m ∧ leadTaken x y < leadLeft x y ∧
      leadAfter m x y < leadBefore x y ∧ leadBefore x y < leadAfter 0 x y := by
  refine ⟨⟨1, 1, by norm_num, by norm_num⟩, ⟨3 / 2, 2, by norm_num, by norm_num⟩, 1,
    by norm_num, ?_, ?_, ?_⟩ <;>
    norm_num [leadTaken, leadLeft, leadAfter, leadBefore, Person.timeAfter, Person.timeBefore]

/-- Steps that multiply. Let `qx` and `qy` be two people's quality on the steps the AI takes, and
`lx` and `ly` their quality on the steps it leaves, with a result's quality the product of the
two. The AI lifts the quality of its steps to at least a floor `f`. If `x` was at least as good as
`y` on those steps, the ratio of `x`'s quality to `y`'s does not widen, whatever the floor. -/
theorem quality_ratio_never_widens {qx qy lx ly f : ℝ} (hqy : 0 < qy) (hq : qy ≤ qx)
    (hlx : 0 < lx) (hly : 0 < ly) :
    (max qx f * lx) / (max qy f * ly) ≤ (qx * lx) / (qy * ly) := by
  have hqx : 0 < qx := lt_of_lt_of_le hqy hq
  have hmy : 0 < max qy f := lt_of_lt_of_le hqy (le_max_left _ _)
  rw [div_le_div_iff₀ (mul_pos hmy hly) (mul_pos hqy hly)]
  rcases le_total f qy with h1 | h1
  · rw [max_eq_left h1, max_eq_left (h1.trans hq)]
  · rw [max_eq_right h1]
    rcases le_total f qx with h2 | h2
    · rw [max_eq_left h2]
      have : qx * lx * (qy * ly) ≤ qx * lx * (f * ly) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h1 hly.le) (mul_pos hqx hlx).le
      linarith
    · rw [max_eq_right h2]
      have : f * lx * (qy * ly) ≤ f * lx * (qx * ly) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hq hly.le)
          (mul_pos (lt_of_lt_of_le hqx h2) hlx).le
      linarith

/-- The criterion of `lead_widens_iff` fails when steps multiply. Here `x` is 2 times as good as `y`
on the AI's steps and 3 times as good on the steps left, so the lead on the steps left is the
larger one. Yet the ratio of their results' quality falls, from 6 to 3. -/
theorem product_criterion_fails :
    ∃ qx qy lx ly f : ℝ, 0 < qy ∧ qy ≤ qx ∧ 0 < lx ∧ 0 < ly ∧ qx / qy < lx / ly ∧
      (max qx f * lx) / (max qy f * ly) < (qx * lx) / (qy * ly) := by
  refine ⟨2, 1, 3, 1, 2, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-- `quality_ratio_never_widens` needs `x` to be at least as good as `y` on the AI's steps. If `x`
is worse there, the floor lifts `x` more and the ratio can widen, even when `x` makes the better
result overall: here `x` is half as good on the AI's steps and ten times as good on the steps left,
and the ratio rises from 5 to 10. -/
theorem quality_ratio_can_widen :
    ∃ qx qy lx ly f : ℝ, 0 < qx ∧ qx < qy ∧ 0 < lx ∧ 0 < ly ∧ 1 < (qx * lx) / (qy * ly) ∧
      (qx * lx) / (qy * ly) < (max qx f * lx) / (max qy f * ly) := by
  refine ⟨1, 2, 10, 1, 2, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-- Once the floor is above both people's quality on the AI's steps, the ratio of their results'
quality is the ratio of their quality on the steps left. -/
theorem quality_ratio_of_floor_ge {qx qy lx ly f : ℝ} (hqy : 0 < qy) (hfx : qx ≤ f)
    (hfy : qy ≤ f) :
    (max qx f * lx) / (max qy f * ly) = lx / ly := by
  have hf : 0 < f := lt_of_lt_of_le hqy hfy
  rw [max_eq_right hfx, max_eq_right hfy]
  exact mul_div_mul_left lx ly (ne_of_gt hf)

end AmplifyOrEqualize
