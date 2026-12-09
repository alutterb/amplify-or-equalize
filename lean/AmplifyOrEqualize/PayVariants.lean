module

public import AmplifyOrEqualize.Training

/-!
# The assumptions of the pay theorems, dropped one at a time

`Pay.lean` and `Training.lean` assume that every result sells for one price, that the newcomers'
results count toward what the buyers wanted, that the AI costs its users nothing, that demand
has one elasticity at every price, and that the outside job pays what it did. This file drops
each in turn.

* A newcomer's result sells for the share `q` of an expert's. The newcomers per expert are
  multiplied by `q` (`fixed_budget_door_discount`), so the expert's pay falls by less
  (`discount_softens`).
* The budget is open to the experts only. Each is paid the budget over their number, whatever
  happens outside (`pay_ring_fenced`). But when the buyers want a quantity of results and some
  are given away, the price is the one at which the givers were paid too (`free_results_clear`).
* The AI costs `c` for each result. Under a fixed budget with no newcomers the expert's pay then
  falls (`ai_price_lowers_pay`). A seller who takes a share of the price of a result takes that
  share of pay (`netPay_share`).
* Demand is a straight line. The pay factor then depends on the size of the market, which no
  constant elasticity allows (`line_demand_depends_on_size`).
* The outside job's pay changes by the factor `ω`. The margin is then counted against the new
  outside pay (`career_repays_outside_iff`).
-/

@[expose] public section

namespace AmplifyOrEqualize

/-! ### A newcomer's result sells for less -/

/-- If a newcomer's result sells for the share `q` of an expert's, the newcomers count as people
who need the time `t / q` for a result at the full price. -/
theorem results_discount {E N s t q : ℝ} (ht : 0 < t) :
    E / s + q * (N / t) = results E N s (t / q) := by
  unfold results
  field_simp

/-- The door case under a fixed budget with that discount: the newcomers per expert are
multiplied by `q` before they are divided by the lead. -/
theorem fixed_budget_door_discount {M E N m q : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 ≤ N)
    (hm : 0 ≤ m) (hq : 0 < q) (x y : Person) :
    pay M E N (x.timeAfter m) (y.timeAfter m / q) / pay M E 0 x.timeBefore y.timeBefore =
      1 / (1 + q * (N / E) / leadAfter m x y) := by
  have hs := x.timeBefore_pos
  have ht := y.timeBefore_pos
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  rw [fixed_budget_factor hM hE hE le_rfl hN hs hs' ht (div_pos ht' hq)]
  unfold expertEquivalents leadAfter
  simp only [zero_div, add_zero]
  field_simp

/-- So the one price is needed. With a discount and some newcomers, the expert is paid more than
at one price. -/
theorem discount_softens {M E N m q : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 < N) (hm : 0 ≤ m)
    (hq : 0 < q) (hq1 : q < 1) (x y : Person) :
    pay M E N (x.timeAfter m) (y.timeAfter m) < pay M E N (x.timeAfter m) (y.timeAfter m / q) := by
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  have hH := expertEquivalents_pos hE hN.le hs' (div_pos ht' hq)
  rw [pay_eq hE hN.le hs' ht', pay_eq hE hN.le hs' (div_pos ht' hq)]
  apply div_lt_div_of_pos_left hM hH
  unfold expertEquivalents
  have h1 : N / (y.timeAfter m / q / x.timeAfter m) = q * (N / (y.timeAfter m / x.timeAfter m)) := by
    field_simp
  have h2 : 0 < N / (y.timeAfter m / x.timeAfter m) := by positivity
  rw [h1]
  nlinarith

/-! ### Who is paid from the budget -/

/-- A budget open to the `E` experts only pays each of them `M / E`, whatever their speed. -/
theorem pay_ring_fenced {M E s t : ℝ} (hE : 0 < E) (hs : 0 < s) (ht : 0 < t) :
    pay M E 0 s t = M / E := by
  rw [pay_eq hE le_rfl hs ht]
  unfold expertEquivalents
  simp

/-- Results given away count all the same when the buyers want a quantity of results. If `N`
people give theirs away and the buyers buy the rest of what they want from the `E` experts, the
price that clears is the one of `payAt`, at which all of them were paid. -/
theorem free_results_clear {A ε E N s t : ℝ} (hA : 0 < A) (hε : 0 < ε) (hE : 0 < E)
    (hN : 0 ≤ N) (hs : 0 < s) (ht : 0 < t) :
    A * priceAt A ε (results E N s t) ^ (-ε) - N / t = E / s := by
  rw [priceAt_clears hA hε (results_pos hE hN hs ht)]
  unfold results
  ring

/-! ### The AI has a price -/

/-- Pay after the AI's price: each result costs its maker `c`. -/
noncomputable def netPay (M E N s t c : ℝ) : ℝ := (M / results E N s t - c) * (1 / s)

theorem netPay_eq (M E N s t c : ℝ) : netPay M E N s t c = pay M E N s t - c / s := by
  unfold netPay pay
  ring

/-- If the AI's price is the share `κ` of what a result sells for, its seller takes that share
of everyone's pay. -/
theorem netPay_share (M E N s t κ : ℝ) :
    netPay M E N s t (κ * (M / results E N s t)) = (1 - κ) * pay M E N s t := by
  unfold netPay pay
  ring

/-- Under a fixed budget with no newcomers, an AI with a price lowers the expert's pay. The pay
before the AI's price is unchanged, and the AI's seller takes `c` for each result. -/
theorem ai_price_lowers_pay {M E s s' t t' c : ℝ} (hE : 0 < E) (hs : 0 < s) (hs' : 0 < s')
    (ht : 0 < t) (ht' : 0 < t') (hc : 0 < c) : netPay M E 0 s' t' c < pay M E 0 s t := by
  rw [netPay_eq, pay_ring_fenced hE hs' ht', pay_ring_fenced hE hs ht]
  have : 0 < c / s' := div_pos hc hs'
  linarith

/-! ### Demand without one elasticity -/

/-- Pay when the buyers want `a - p` results at price `p`, a straight line. The price at which
they want what the field produces is `a` minus the field's results. -/
noncomputable def payLine (a E N s t : ℝ) : ℝ := (a - results E N s t) * (1 / s)

/-- With that demand the pay factor depends on the size of the market. One expert becomes four
times as fast and no one comes in. Where the buyers want 5 results at a price of zero the
expert's pay is unchanged, and where they want 9 it is multiplied by 5/2. With one elasticity at
every price the two factors would be equal (`expert_pay_change_door`). -/
theorem line_demand_depends_on_size :
    payLine 5 1 0 (1 / 4) 1 / payLine 5 1 0 1 1 = 1 ∧
      payLine 9 1 0 (1 / 4) 1 / payLine 9 1 0 1 1 = 5 / 2 := by
  constructor <;> norm_num [payLine, results]

/-! ### The outside job's pay changes -/

/-- The fixed-budget test when the AI also multiplies the outside job's pay by `ω`. The margin
is counted against the new outside pay: `π / (ω * b) - 1`. With `ω = 1` this is
`career_repays_fixed_budget_door_iff`. -/
theorem career_repays_outside_iff {VT VW σ w π ω M E N m : ℝ} (hVW : 0 < VW) (hw : 0 < w)
    (hω : 0 < ω) (hb : 0 < breakEven VT VW σ) (hM : 0 < M) (hE : 0 < E) (hN : 0 ≤ N)
    (hm : 0 ≤ m) (x y : Person) :
    untrainedValue VT VW (ω * w) ≤ trainedValue VT VW σ (ω * w)
        (π * (pay M E N (x.timeAfter m) (y.timeAfter m) / pay M E 0 x.timeBefore y.timeBefore) * w) ↔
      N / E ≤ leadAfter m x y * (π / (ω * breakEven VT VW σ) - 1) := by
  have key : ∀ ρ : ℝ, π * ρ * w / (ω * w) = π / ω * ρ := by
    intro ρ
    rw [mul_div_mul_right _ _ hw.ne']
    ring
  have hL : 0 < leadAfter m x y := div_pos (y.timeAfter_pos hm) (x.timeAfter_pos hm)
  rw [training_repays_iff hVW (mul_pos hω hw), fixed_budget_door hM hE hN hm x y, key,
    tolerable_newcomers hb (div_nonneg hN hE.le) hL, div_div]

/-! ### The newcomer's side -/

/-- A newcomer's living under a fixed budget. Before the AI the experts alone shared the budget,
and each was paid `π` times an outside job's pay `w`, which does not change. With the AI, `N`
newcomers contribute and are paid from the same budget at the same price. One of them is paid at
least the outside job's pay exactly when the lead with the AI plus the newcomers per expert is at
most `π`. -/
theorem newcomer_living_iff {w π M E N m : ℝ} (hw : 0 < w) (hE : 0 < E) (hN : 0 ≤ N)
    (hm : 0 ≤ m) (x y : Person) (hπ : pay M E 0 x.timeBefore y.timeBefore = π * w) :
    w ≤ pay M N E (y.timeAfter m) (x.timeAfter m) ↔ leadAfter m x y + N / E ≤ π := by
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  have hL : 0 < leadAfter m x y := div_pos ht' hs'
  have hsum : 0 < leadAfter m x y + N / E := add_pos_of_pos_of_nonneg hL (div_nonneg hN hE.le)
  rw [pay_ring_fenced hE x.timeBefore_pos y.timeBefore_pos] at hπ
  have key : pay M N E (y.timeAfter m) (x.timeAfter m) = π * w / (leadAfter m x y + N / E) := by
    rw [← hπ]
    unfold pay results leadAfter
    field_simp
    ring
  rw [key, le_div_iff₀ hsum]
  constructor
  · intro h
    have h' : w * (leadAfter m x y + N / E) ≤ w * π := by linarith
    exact le_of_mul_le_mul_left h' hw
  · intro h
    have h' : w * (leadAfter m x y + N / E) ≤ w * π := mul_le_mul_of_nonneg_left h hw.le
    linarith

end AmplifyOrEqualize
