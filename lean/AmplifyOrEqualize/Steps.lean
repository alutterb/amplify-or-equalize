module

public import Mathlib

/-!
# The steps an AI takes and the steps it leaves

The setting. One result (a paper, a proof) takes a person some time. Split that time in two:
`taken` is the time on the steps an AI will take over, and `left` is the time on the steps that
stay with the person. With the AI, the taken steps cost machine time `m` instead, the same `m`
for everyone who has access. A person's output is results per unit of time, one over the time for
one result.

Take two people, `x` and `y`. The *lead* of `x` over `y` is the ratio of their outputs, which is
the ratio of their times turned over: `y`'s time divided by `x`'s. Think of `x` as the expert and
`y` as the newcomer, although the definitions do not assume who is faster, and a theorem that needs
it says so.

The results.

* Before the AI, the lead is an average of the lead on the taken steps and the lead on the steps
  left, weighted by how `x` splits their time (`leadBefore_eq_weighted`). So it lies between the
  two (`leadBefore_between`).
* With the AI, the lead is an average of 1 and the lead on the steps left
  (`leadAfter_eq_weighted`). With free machine time it is exactly the lead on the steps left
  (`leadAfter_zero`).
* So with free machine time the lead widens exactly when the lead on the steps left is larger
  than the lead on the steps taken (`lead_widens_iff`), and narrows exactly when it is smaller
  (`lead_narrows_iff`). In shares of time: it widens exactly when `x` was spending the larger
  share of their time on the steps taken (`lead_widens_iff_share`). With machine time `m` the exact condition is
  `lead_widens_iff_of_machine_time`.
* If the two need the same time on the steps left, the lead with the AI is 1
  (`leadAfter_eq_one_of_left_eq`).
* The gap in results per unit of time can widen while the lead narrows
  (`gap_widens_while_lead_narrows`).
* An advantage on the steps left is amplified, in the lead and in the gap, when the two were
  equal on the steps taken (`lead_widens_of_taken_eq`, `gap_widens_of_taken_eq`).
* Entry. A person contributes when one result fits in a time budget. Whether a person gets in
  with the AI depends on their steps left and not on their steps taken (`entry_ignores_taken`,
  `not_contributesAfter_of_left_gt`), and a newcomer can get in while an expert's lead over
  someone already contributing widens (`door_opens_and_lead_widens`).
* When the AI takes the step on which one person was furthest ahead, the lead can narrow, the gap
  widen and the door open, all at once (`lead_narrows_gap_widens_door_opens`).
* A collective of `N` people out-produces one expert exactly when `N` exceeds the expert's lead
  over one of them (`collective_outproduces_iff`).
* A machine faster than a person was on its steps makes that person faster
  (`timeAfter_lt_timeBefore`).
-/

@[expose] public section

namespace AmplifyOrEqualize

/-- The time one person needs for one result, split in two. `taken` is the time on the steps the
AI will take over. `left` is the time on the steps that stay with the person. -/
structure Person where
  /-- Time on the steps the AI will take over. -/
  taken : ℝ
  /-- Time on the steps that stay with the person. -/
  left : ℝ
  taken_pos : 0 < taken
  left_pos : 0 < left

namespace Person

/-- Time for one result without the AI. -/
def timeBefore (p : Person) : ℝ := p.taken + p.left

/-- Time for one result with the AI: the taken steps cost machine time `m`. -/
def timeAfter (m : ℝ) (p : Person) : ℝ := m + p.left

theorem timeBefore_pos (p : Person) : 0 < p.timeBefore :=
  add_pos p.taken_pos p.left_pos

theorem timeAfter_pos {m : ℝ} (hm : 0 ≤ m) (p : Person) : 0 < p.timeAfter m :=
  add_pos_of_nonneg_of_pos hm p.left_pos

end Person

/-- With a machine faster than the person was on its steps, one result costs the person less time
than before. In this model such an AI makes no one slower. -/
theorem timeAfter_lt_timeBefore {m : ℝ} {p : Person} (h : m < p.taken) :
    p.timeAfter m < p.timeBefore := by
  unfold Person.timeAfter Person.timeBefore
  linarith

/-- The lead of `x` over `y` without the AI: `y`'s time for one result divided by `x`'s. -/
noncomputable def leadBefore (x y : Person) : ℝ := y.timeBefore / x.timeBefore

/-- The lead of `x` over `y` with the AI at machine time `m`. -/
noncomputable def leadAfter (m : ℝ) (x y : Person) : ℝ := y.timeAfter m / x.timeAfter m

/-- The lead of `x` over `y` on the steps the AI takes. -/
noncomputable def leadTaken (x y : Person) : ℝ := y.taken / x.taken

/-- The lead of `x` over `y` on the steps the AI leaves. -/
noncomputable def leadLeft (x y : Person) : ℝ := y.left / x.left

/-- The lead is the ratio of outputs, where output is results per unit of time. -/
theorem leadBefore_eq_output_ratio (x y : Person) :
    leadBefore x y = (1 / x.timeBefore) / (1 / y.timeBefore) := by
  have hx := x.timeBefore_pos
  have hy := y.timeBefore_pos
  unfold leadBefore
  field_simp

/-- The same with the AI. -/
theorem leadAfter_eq_output_ratio {m : ℝ} (hm : 0 ≤ m) (x y : Person) :
    leadAfter m x y = (1 / x.timeAfter m) / (1 / y.timeAfter m) := by
  have hx := x.timeAfter_pos hm
  have hy := y.timeAfter_pos hm
  unfold leadAfter
  field_simp

/-- Without the AI, the lead is an average of the lead on the taken steps and the lead on the
steps left. The weights are the shares of `x`'s time that go to each, and they add up to 1. -/
theorem leadBefore_eq_weighted (x y : Person) :
    leadBefore x y =
      x.taken / x.timeBefore * leadTaken x y + x.left / x.timeBefore * leadLeft x y := by
  have h1 := x.taken_pos
  have h2 := x.left_pos
  have h3 := x.timeBefore_pos
  unfold leadBefore leadTaken leadLeft
  unfold Person.timeBefore at *
  field_simp

/-- Before the AI the lead lies between the lead on the steps taken and the lead on the steps
left. -/
theorem leadBefore_between (x y : Person) :
    min (leadTaken x y) (leadLeft x y) ≤ leadBefore x y ∧
      leadBefore x y ≤ max (leadTaken x y) (leadLeft x y) := by
  rw [leadBefore_eq_weighted]
  have hT := x.timeBefore_pos
  have ha : 0 ≤ x.taken / x.timeBefore := div_nonneg x.taken_pos.le hT.le
  have hb : 0 ≤ x.left / x.timeBefore := div_nonneg x.left_pos.le hT.le
  have hab : x.taken / x.timeBefore + x.left / x.timeBefore = 1 := by
    rw [← add_div]
    exact div_self hT.ne'
  constructor
  · have h1 := mul_le_mul_of_nonneg_left (min_le_left (leadTaken x y) (leadLeft x y)) ha
    have h2 := mul_le_mul_of_nonneg_left (min_le_right (leadTaken x y) (leadLeft x y)) hb
    have h3 : (x.taken / x.timeBefore + x.left / x.timeBefore) * min (leadTaken x y) (leadLeft x y)
        = min (leadTaken x y) (leadLeft x y) := by rw [hab, one_mul]
    linarith
  · have h1 := mul_le_mul_of_nonneg_left (le_max_left (leadTaken x y) (leadLeft x y)) ha
    have h2 := mul_le_mul_of_nonneg_left (le_max_right (leadTaken x y) (leadLeft x y)) hb
    have h3 : (x.taken / x.timeBefore + x.left / x.timeBefore) * max (leadTaken x y) (leadLeft x y)
        = max (leadTaken x y) (leadLeft x y) := by rw [hab, one_mul]
    linarith

/-- With the AI, the lead is an average of 1 and the lead on the steps left. The weight on 1 is
the share of `x`'s time that is machine time. -/
theorem leadAfter_eq_weighted {m : ℝ} (hm : 0 ≤ m) (x y : Person) :
    leadAfter m x y =
      m / x.timeAfter m * 1 + x.left / x.timeAfter m * leadLeft x y := by
  have h2 := x.left_pos
  have h3 := x.timeAfter_pos hm
  unfold leadAfter leadLeft
  unfold Person.timeAfter at *
  field_simp

/-- With free machine time, the lead is exactly the lead on the steps left. -/
theorem leadAfter_zero (x y : Person) : leadAfter 0 x y = leadLeft x y := by
  simp [leadAfter, leadLeft, Person.timeAfter]

/-- With machine time `m`, the lead widens exactly when the machine time, multiplied by how much
longer `y` took than `x` before, is below `y.left * x.taken - y.taken * x.left`. That last
quantity is positive exactly when the lead on the steps left is larger than the lead on the steps
taken. -/
theorem lead_widens_iff_of_machine_time {m : ℝ} (hm : 0 ≤ m) (x y : Person) :
    leadBefore x y < leadAfter m x y ↔
      m * (y.timeBefore - x.timeBefore) < y.left * x.taken - y.taken * x.left := by
  have h1 := x.timeBefore_pos
  have h2 := x.timeAfter_pos hm
  unfold leadBefore leadAfter
  rw [div_lt_div_iff₀ h1 h2]
  unfold Person.timeBefore Person.timeAfter
  constructor <;> intro h <;> nlinarith

/-- With free machine time, the lead widens exactly when the lead on the steps left is larger
than the lead on the steps taken. -/
theorem lead_widens_iff (x y : Person) :
    leadBefore x y < leadAfter 0 x y ↔ leadTaken x y < leadLeft x y := by
  rw [lead_widens_iff_of_machine_time le_rfl]
  unfold leadTaken leadLeft
  rw [div_lt_div_iff₀ x.taken_pos x.left_pos]
  constructor <;> intro h <;> nlinarith

/-- The same condition in shares of time. The lead of `x` over `y` widens exactly when `x` was
spending a larger share of their time on the steps the AI takes than `y` was. -/
theorem lead_widens_iff_share (x y : Person) :
    leadBefore x y < leadAfter 0 x y ↔ y.taken / y.timeBefore < x.taken / x.timeBefore := by
  rw [lead_widens_iff]
  have hx := x.taken_pos
  have hxl := x.left_pos
  have hTx := x.timeBefore_pos
  have hTy := y.timeBefore_pos
  unfold leadTaken leadLeft
  rw [div_lt_div_iff₀ hx hxl, div_lt_div_iff₀ hTy hTx]
  unfold Person.timeBefore
  constructor <;> intro h <;> nlinarith

/-- With free machine time, the lead narrows exactly when the lead on the steps left is smaller
than the lead on the steps taken. -/
theorem lead_narrows_iff (x y : Person) :
    leadAfter 0 x y < leadBefore x y ↔ leadLeft x y < leadTaken x y := by
  have h1 := x.timeBefore_pos
  have h2 := x.timeAfter_pos (le_refl 0)
  unfold leadBefore leadAfter leadTaken leadLeft
  rw [div_lt_div_iff₀ h2 h1, div_lt_div_iff₀ x.left_pos x.taken_pos]
  unfold Person.timeBefore Person.timeAfter
  constructor <;> intro h <;> nlinarith

/-- With free machine time, the lead stays the same exactly when the two step leads are equal. -/
theorem lead_same_iff (x y : Person) :
    leadAfter 0 x y = leadBefore x y ↔ leadLeft x y = leadTaken x y := by
  constructor
  · intro h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact absurd h (ne_of_lt ((lead_narrows_iff x y).mpr hlt))
    · exact absurd h (ne_of_gt ((lead_widens_iff x y).mpr hgt))
  · intro h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact absurd h (ne_of_lt ((lead_narrows_iff x y).mp hlt))
    · exact absurd h (ne_of_gt ((lead_widens_iff x y).mp hgt))

/-- Machine time works against widening. If `y` took at least as long as `x` before, and the lead
widens at machine time `m`, then it widens at every smaller machine time. -/
theorem lead_widens_of_less_machine_time {m m' : ℝ} (hm' : 0 ≤ m') (hmm : m' ≤ m) (x y : Person)
    (hxy : x.timeBefore ≤ y.timeBefore) (h : leadBefore x y < leadAfter m x y) :
    leadBefore x y < leadAfter m' x y := by
  rw [lead_widens_iff_of_machine_time (hm'.trans hmm)] at h
  rw [lead_widens_iff_of_machine_time hm']
  have : m' * (y.timeBefore - x.timeBefore) ≤ m * (y.timeBefore - x.timeBefore) :=
    mul_le_mul_of_nonneg_right hmm (sub_nonneg.mpr hxy)
  linarith

/-- If the two need the same time on the steps left, the lead with the AI is 1. -/
theorem leadAfter_eq_one_of_left_eq {m : ℝ} (hm : 0 ≤ m) {x y : Person} (h : x.left = y.left) :
    leadAfter m x y = 1 := by
  have h2 := x.timeAfter_pos hm
  unfold leadAfter Person.timeAfter at *
  rw [← h]
  exact div_self (ne_of_gt h2)

/-- An advantage on the steps left is amplified. If the two were equally fast on the steps the AI
takes, `x` is faster on the steps it leaves, and the machine is faster than they were, then the
lead of `x` widens. -/
theorem lead_widens_of_taken_eq {m : ℝ} (hm : 0 ≤ m) {x y : Person} (ht : x.taken = y.taken)
    (hl : x.left < y.left) (hfast : m < x.taken) : leadBefore x y < leadAfter m x y := by
  rw [lead_widens_iff_of_machine_time hm]
  unfold Person.timeBefore
  rw [← ht]
  nlinarith

/-! ### Levels: results per unit of time -/

/-- The gap in output without the AI: `x`'s results per unit of time minus `y`'s. -/
noncomputable def gapBefore (x y : Person) : ℝ := 1 / x.timeBefore - 1 / y.timeBefore

/-- The gap in output with the AI at machine time `m`. -/
noncomputable def gapAfter (m : ℝ) (x y : Person) : ℝ := 1 / x.timeAfter m - 1 / y.timeAfter m

/-- The gap can widen while the lead narrows. Here `x` needs 9 and 1, `y` needs 27 and 2. The lead
falls from 2.9 to 2, and the gap in results per unit of time rises from about 0.07 to 0.5. -/
theorem gap_widens_while_lead_narrows :
    ∃ x y : Person, leadAfter 0 x y < leadBefore x y ∧ gapBefore x y < gapAfter 0 x y := by
  refine ⟨⟨9, 1, by norm_num, by norm_num⟩, ⟨27, 2, by norm_num, by norm_num⟩, ?_, ?_⟩ <;>
    norm_num [leadAfter, leadBefore, gapBefore, gapAfter, Person.timeAfter, Person.timeBefore]

/-- The gap in output between two people, at any time `s` spent on the steps the AI takes when
both spend the same, is the difference of their times on the steps left divided by the product of
their two total times. -/
theorem gap_formula {s : ℝ} (hs : 0 ≤ s) (x y : Person) :
    1 / (s + x.left) - 1 / (s + y.left) = (y.left - x.left) / ((s + x.left) * (s + y.left)) := by
  have hx : 0 < s + x.left := add_pos_of_nonneg_of_pos hs x.left_pos
  have hy : 0 < s + y.left := add_pos_of_nonneg_of_pos hs y.left_pos
  field_simp
  ring

/-- An advantage on the steps left is amplified in levels too. Under the hypotheses of
`lead_widens_of_taken_eq`, the gap in results per unit of time widens. -/
theorem gap_widens_of_taken_eq {m : ℝ} (hm : 0 ≤ m) {x y : Person} (ht : x.taken = y.taken)
    (hl : x.left < y.left) (hfast : m < x.taken) : gapBefore x y < gapAfter m x y := by
  have ha : 0 ≤ x.taken := x.taken_pos.le
  unfold gapBefore gapAfter Person.timeBefore Person.timeAfter
  rw [← ht, gap_formula ha x y, gap_formula hm x y]
  have h1 : 0 < m + x.left := add_pos_of_nonneg_of_pos hm x.left_pos
  have h2 : 0 < m + y.left := add_pos_of_nonneg_of_pos hm y.left_pos
  have h3 : 0 < y.left - x.left := sub_pos.mpr hl
  apply div_lt_div_of_pos_left h3 (mul_pos h1 h2)
  have h4 : m + x.left < x.taken + x.left := by linarith
  have h5 : m + y.left < x.taken + y.left := by linarith
  exact mul_lt_mul h4 h5.le h2 (by linarith)

/-! ### Entry -/

/-- Without the AI, a person contributes when one result fits in the time budget `B`. -/
def contributesBefore (B : ℝ) (p : Person) : Prop := p.timeBefore ≤ B

/-- With the AI at machine time `m`, the same test on the new time. -/
def contributesAfter (B m : ℝ) (p : Person) : Prop := p.timeAfter m ≤ B

/-- Whether a person gets in with the AI depends on their steps left and not on their steps
taken: two people with the same time on the steps left get in together or not at all. -/
theorem entry_ignores_taken {B m : ℝ} {p q : Person} (h : p.left = q.left) :
    contributesAfter B m p ↔ contributesAfter B m q := by
  unfold contributesAfter Person.timeAfter
  rw [h]

/-- A person whose steps left do not fit in the budget stays out, however fast the machine. -/
theorem not_contributesAfter_of_left_gt {B m : ℝ} (hm : 0 ≤ m) {p : Person} (h : B < p.left) :
    ¬ contributesAfter B m p := by
  unfold contributesAfter Person.timeAfter
  intro hc
  linarith

/-- A person whose steps left fit in the budget gets in once the machine is fast enough, however
long the taken steps used to take them. -/
theorem contributesAfter_of_left_lt {B : ℝ} {p : Person} (h : p.left < B) :
    ∃ m : ℝ, 0 < m ∧ contributesAfter B m p := by
  refine ⟨B - p.left, by linarith, ?_⟩
  unfold contributesAfter Person.timeAfter
  linarith

/-- Both at once. With a budget of 10 and free machine time: `x` (4 and 1) and `y` (4 and 4)
contribute before, `z` (30 and 5) does not. With the AI, `z` gets in, and the lead of `x` over `y`
widens from 1.6 to 4. -/
theorem door_opens_and_lead_widens :
    ∃ (x y z : Person) (B : ℝ), contributesBefore B x ∧ contributesBefore B y ∧
      ¬ contributesBefore B z ∧ contributesAfter B 0 z ∧ leadBefore x y < leadAfter 0 x y := by
  refine ⟨⟨4, 1, by norm_num, by norm_num⟩, ⟨4, 4, by norm_num, by norm_num⟩,
    ⟨30, 5, by norm_num, by norm_num⟩, 10, ?_, ?_, ?_, ?_, ?_⟩ <;>
    norm_num [contributesBefore, contributesAfter, leadBefore, leadAfter, Person.timeBefore,
      Person.timeAfter]

/-- The expert of the write-up's example, in months: 6 on the step the AI takes (solving) and 2 on
the steps it leaves (posing the question and checking the answer). -/
noncomputable def exampleExpert : Person := ⟨6, 2, by norm_num, by norm_num⟩

/-- The newcomer of the example: 120 months on the step the AI takes and 9 on the steps it leaves. -/
noncomputable def exampleNewcomer : Person := ⟨120, 9, by norm_num, by norm_num⟩

/-- The numbers of the example, with a budget of 24 months and a machine that takes no time. Before,
the newcomer cannot contribute. With the AI the newcomer gets in, the expert's lead falls from
129/8 (about 16) to 9/2, and the gap in results per month rises from 121/1032 (about 0.12) to 7/18
(about 0.39). -/
theorem example_numbers :
    contributesBefore 24 exampleExpert ∧ ¬ contributesBefore 24 exampleNewcomer ∧
      contributesAfter 24 0 exampleNewcomer ∧
      leadBefore exampleExpert exampleNewcomer = 129 / 8 ∧
      leadAfter 0 exampleExpert exampleNewcomer = 9 / 2 ∧
      gapBefore exampleExpert exampleNewcomer = 121 / 1032 ∧
      gapAfter 0 exampleExpert exampleNewcomer = 7 / 18 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    norm_num [exampleExpert, exampleNewcomer, contributesBefore, contributesAfter, leadBefore,
      leadAfter, gapBefore, gapAfter, Person.timeBefore, Person.timeAfter]

/-- All three at once, when the AI takes the step on which `x` was furthest ahead: the door opens
for `y`, the lead of `x` narrows, and the gap widens. The example above is such a pair. -/
theorem lead_narrows_gap_widens_door_opens :
    ∃ (x y : Person) (B : ℝ), contributesBefore B x ∧ ¬ contributesBefore B y ∧
      contributesAfter B 0 y ∧ leadAfter 0 x y < leadBefore x y ∧
      gapBefore x y < gapAfter 0 x y := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := example_numbers
  refine ⟨exampleExpert, exampleNewcomer, 24, h1, h2, h3, ?_, ?_⟩
  · rw [h4, h5]; norm_num
  · rw [h6, h7]; norm_num

/-- The two step leads of the example: the newcomer needs 20 times as long as the expert on the step
the AI takes, and 9/2 times as long on the steps it leaves. -/
theorem example_step_leads :
    leadTaken exampleExpert exampleNewcomer = 20 ∧
      leadLeft exampleExpert exampleNewcomer = 9 / 2 := by
  refine ⟨?_, ?_⟩ <;> norm_num [exampleExpert, exampleNewcomer, leadTaken, leadLeft]

/-- The first person of the write-up's second pair, in months: 4 on the step the AI takes and 1 on
the steps it leaves. -/
noncomputable def exampleQuick : Person := ⟨4, 1, by norm_num, by norm_num⟩

/-- The second person of that pair: 4 months on the step the AI takes and 4 on the steps it
leaves. -/
noncomputable def exampleSlow : Person := ⟨4, 4, by norm_num, by norm_num⟩

/-- The numbers of the second pair, with a machine that takes no time. The two are level on the
step the AI takes, the lead on the steps left is 4, and the lead on the whole result rises from
8/5 to 4. -/
theorem example_amplifying_numbers :
    leadTaken exampleQuick exampleSlow = 1 ∧ leadLeft exampleQuick exampleSlow = 4 ∧
      leadBefore exampleQuick exampleSlow = 8 / 5 ∧ leadAfter 0 exampleQuick exampleSlow = 4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    norm_num [exampleQuick, exampleSlow, leadTaken, leadLeft, leadBefore, leadAfter,
      Person.timeBefore, Person.timeAfter]

/-- A collective against one expert. `N` people like `y` together produce more than one person
like `x` exactly when `N` is larger than the lead of `x` over `y`. -/
theorem collective_outproduces_iff {m : ℝ} (hm : 0 ≤ m) (x y : Person) (N : ℝ) :
    1 / x.timeAfter m < N * (1 / y.timeAfter m) ↔ leadAfter m x y < N := by
  have hx := x.timeAfter_pos hm
  have hy := y.timeAfter_pos hm
  have key : N * (1 / y.timeAfter m) * x.timeAfter m = N * x.timeAfter m / y.timeAfter m := by
    field_simp
  unfold leadAfter
  rw [div_lt_iff₀ hx, div_lt_iff₀ hx, key, lt_div_iff₀ hy, one_mul]

end AmplifyOrEqualize
