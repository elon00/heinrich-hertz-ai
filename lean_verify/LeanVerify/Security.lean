import LeanVerify.Invariants
namespace LeanVerify
theorem heinrich_hertz_ai_curve_price_nonzero (supply : Nat) :
    heinrich_hertz_aiCurvePrice supply > 0 := by
  unfold heinrich_hertz_aiCurvePrice heinrich_hertz_aiInitialPrice
  omega

theorem heinrich_hertz_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : heinrich_hertz_aiDisburse st caller amt = none := by
  simp [heinrich_hertz_aiDisburse, hAuth]

theorem heinrich_hertz_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : heinrich_hertz_aiDisburse st caller amt = none := by
  unfold heinrich_hertz_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
