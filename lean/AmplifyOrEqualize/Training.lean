module

public import AmplifyOrEqualize.Pay

/-!
# Does the training still repay?

A research career starts with years of training at low pay. This file asks when that training
repays, against two alternatives.

* A career that trains first repays the training exactly when trained pay over untrained pay is
  at least the break-even premium `breakEven` (`training_repays_iff`).
* Against untrained research, where both sell results at one price, the test is on the lead
  alone, whatever the price (`training_repays_in_research_iff`).
* Against an outside job, the test is on the level of pay: the premium research paid before,
  times the factor by which the expert's pay changed, must be at least the break-even premium
  (`career_repays_iff`).
* Under a fixed budget that gives a margin: the career repays exactly while the newcomers'
  results over the experts' results stay at most the premium over the break-even premium, minus
  one (`fixed_budget_margin`, `crowd_is_results_ratio`). Counted in people, the newcomers per
  expert may be at most the lead after times that margin (`tolerable_newcomers`).
* For any elasticity of demand the condition is `career_repays_door_iff`.
-/

@[expose] public section

namespace AmplifyOrEqualize

/-- The value of a career that trains first. `VT` is the value today of one unit of pay per year
over the training years, and `VW` the same over the working years that follow. During training
the person is paid the share `σ` of the untrained pay `wU`, and afterwards the trained pay
`wT`. -/
def trainedValue (VT VW σ wU wT : ℝ) : ℝ := VT * (σ * wU) + VW * wT

/-- The value of the same years at the untrained pay `wU`. -/
def untrainedValue (VT VW wU : ℝ) : ℝ := (VT + VW) * wU

/-- The break-even premium: how many times the untrained pay the trained pay must be for the
training to repay. -/
noncomputable def breakEven (VT VW σ : ℝ) : ℝ := 1 + (1 - σ) * VT / VW

/-- With no discounting and no pay during training, `T` years of training in a career of `C`
years give the break-even premium `C / (C - T)`. -/
theorem breakEven_undiscounted {T C : ℝ} (h : T < C) : breakEven T (C - T) 0 = C / (C - T) := by
  have h1 : C - T ≠ 0 := by linarith [sub_pos.mpr h]
  unfold breakEven
  field_simp
  ring

/-- Training repays exactly when trained pay over untrained pay is at least the break-even
premium. -/
theorem training_repays_iff {VT VW σ wU wT : ℝ} (hVW : 0 < VW) (hwU : 0 < wU) :
    untrainedValue VT VW wU ≤ trainedValue VT VW σ wU wT ↔ breakEven VT VW σ ≤ wT / wU := by
  unfold untrainedValue trainedValue breakEven
  rw [le_div_iff₀ hwU, show (1 + (1 - σ) * VT / VW) * wU = ((VT + VW) * wU - VT * (σ * wU)) / VW by
    field_simp; ring, div_le_iff₀ hVW]
  constructor <;> intro h <;> nlinarith

/-- Against untrained research. If the trained and the untrained sell results at one price `p`,
whatever it is, training repays exactly when the lead is at least the break-even premium. With
the AI of `Steps.lean` and a machine that takes no time, the lead is the lead on the steps
left. -/
theorem training_repays_in_research_iff {VT VW σ p s t : ℝ} (hVW : 0 < VW) (hp : 0 < p)
    (hs : 0 < s) (ht : 0 < t) :
    untrainedValue VT VW (p * (1 / t)) ≤ trainedValue VT VW σ (p * (1 / t)) (p * (1 / s)) ↔
      breakEven VT VW σ ≤ t / s := by
  rw [training_repays_iff hVW (by positivity), pay_ratio_at_one_price hp hs ht]

/-- Against an outside job that pays `w`. If research paid `π` times the outside job before, and
the expert's pay is then multiplied by `ρ`, the research career repays its training exactly when
`π * ρ` is at least the break-even premium. -/
theorem career_repays_iff {VT VW σ w π ρ : ℝ} (hVW : 0 < VW) (hw : 0 < w) :
    untrainedValue VT VW w ≤ trainedValue VT VW σ w (π * ρ * w) ↔ breakEven VT VW σ ≤ π * ρ := by
  rw [training_repays_iff hVW hw, mul_div_assoc, div_self hw.ne', mul_one]

/-- The margin under a fixed budget. With `ρ = 1 / (1 + c)`, where `c` is the newcomers per
expert divided by the lead after, the career repays exactly while `c` is at most the premium
over the break-even premium, minus one. -/
theorem fixed_budget_margin {b π c : ℝ} (hb : 0 < b) (hc : 0 ≤ c) :
    b ≤ π * (1 / (1 + c)) ↔ c ≤ π / b - 1 := by
  have h1 : (0 : ℝ) < 1 + c := by linarith
  rw [mul_one_div, le_div_iff₀ h1, le_sub_iff_add_le, le_div_iff₀ hb]
  constructor <;> intro h <;> nlinarith

/-- What `c` measures: the newcomers per expert divided by the lead is the newcomers' results
over the experts' results. -/
theorem crowd_is_results_ratio {E N s t : ℝ} (hE : 0 < E) (hs : 0 < s) (ht : 0 < t) :
    N / E / (t / s) = N / t / (E / s) := by
  field_simp

/-- The same margin counted in people. Under a fixed budget the career repays exactly while the
newcomers per expert, `n`, are at most the lead after times the margin. -/
theorem tolerable_newcomers {b π n L : ℝ} (hb : 0 < b) (hn : 0 ≤ n) (hL : 0 < L) :
    b ≤ π * (1 / (1 + n / L)) ↔ n ≤ L * (π / b - 1) := by
  rw [fixed_budget_margin hb (div_nonneg hn hL.le), div_le_iff₀ hL, mul_comm]

/-- The margin for any elasticity. With room `r` (the speed-up to the power `ε - 1`) and
crowding `1 + c`, the career repays exactly while `1 + c` is at most the room times the premium
over the break-even premium, to the power `ε`. -/
theorem career_repays_door_iff {b π r c ε : ℝ} (hb : 0 < b) (hπ : 0 < π) (hr : 0 < r)
    (hc : 0 ≤ c) (hε : 0 < ε) :
    b ≤ π * (r / (1 + c)) ^ (1 / ε) ↔ 1 + c ≤ r * (π / b) ^ ε := by
  have h1 : (0 : ℝ) < 1 + c := by linarith
  have hq : 0 < r / (1 + c) := div_pos hr h1
  have hpb : 0 < π / b := div_pos hπ hb
  have hpow : 0 < (r / (1 + c)) ^ (1 / ε) := Real.rpow_pos_of_pos hq _
  have hpbε : 0 < (π / b) ^ ε := Real.rpow_pos_of_pos hpb _
  have hback : ((r / (1 + c)) ^ (1 / ε)) ^ ε = r / (1 + c) := by
    rw [← Real.rpow_mul hq.le, one_div_mul_cancel hε.ne', Real.rpow_one]
  have hstep : b ≤ π * (r / (1 + c)) ^ (1 / ε) ↔ (b / π) ^ ε ≤ r / (1 + c) := by
    have h2 : b ≤ π * (r / (1 + c)) ^ (1 / ε) ↔ b / π ≤ (r / (1 + c)) ^ (1 / ε) := by
      rw [div_le_iff₀ hπ, mul_comm]
    rw [h2, ← Real.rpow_le_rpow_iff (div_pos hb hπ).le hpow.le hε, hback]
  have hinv : (b / π) ^ ε = ((π / b) ^ ε)⁻¹ := by
    rw [← Real.inv_rpow hpb.le, inv_div]
  rw [hstep, hinv, le_div_iff₀ h1, inv_mul_le_iff₀ hpbε, mul_comm]

/-- Against untrained research with an AI that takes no time: at any one price `p`, training
repays exactly when the lead on the steps left is at least the break-even premium. -/
theorem training_repays_with_ai_iff {VT VW σ p : ℝ} (hVW : 0 < VW) (hp : 0 < p) (x y : Person) :
    untrainedValue VT VW (p * (1 / y.timeAfter 0)) ≤
        trainedValue VT VW σ (p * (1 / y.timeAfter 0)) (p * (1 / x.timeAfter 0)) ↔
      breakEven VT VW σ ≤ leadLeft x y := by
  rw [training_repays_in_research_iff hVW hp (x.timeAfter_pos le_rfl) (y.timeAfter_pos le_rfl),
    ← leadAfter_zero]
  rfl

/-- The whole of the fixed-budget test in one statement. Research paid `π` times an outside job
before the AI, and that job's pay `w` does not change. The budget `M` and the number of experts
`E` are the same before and after, and `N` newcomers who were outside the door before now
contribute. The trained career still repays exactly while the newcomers per expert are at most
the lead with the AI times the margin. -/
theorem career_repays_fixed_budget_door_iff {VT VW σ w π M E N m : ℝ} (hVW : 0 < VW)
    (hw : 0 < w) (hb : 0 < breakEven VT VW σ) (hM : 0 < M) (hE : 0 < E) (hN : 0 ≤ N)
    (hm : 0 ≤ m) (x y : Person) :
    untrainedValue VT VW w ≤ trainedValue VT VW σ w
        (π * (pay M E N (x.timeAfter m) (y.timeAfter m) / pay M E 0 x.timeBefore y.timeBefore) * w) ↔
      N / E ≤ leadAfter m x y * (π / breakEven VT VW σ - 1) := by
  rw [career_repays_iff hVW hw, fixed_budget_door hM hE hN hm x y]
  exact tolerable_newcomers hb (div_nonneg hN hE.le)
    (div_pos (y.timeAfter_pos hm) (x.timeAfter_pos hm))

/-- The same with an AI that takes no time: the bound is the lead on the steps left. -/
theorem career_repays_fixed_budget_door_zero_iff {VT VW σ w π M E N : ℝ} (hVW : 0 < VW)
    (hw : 0 < w) (hb : 0 < breakEven VT VW σ) (hM : 0 < M) (hE : 0 < E) (hN : 0 ≤ N)
    (x y : Person) :
    untrainedValue VT VW w ≤ trainedValue VT VW σ w
        (π * (pay M E N (x.timeAfter 0) (y.timeAfter 0) / pay M E 0 x.timeBefore y.timeBefore) * w) ↔
      N / E ≤ leadLeft x y * (π / breakEven VT VW σ - 1) := by
  rw [career_repays_fixed_budget_door_iff hVW hw hb hM hE hN le_rfl x y, leadAfter_zero]

end AmplifyOrEqualize
