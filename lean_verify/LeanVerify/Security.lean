import LeanVerify.Invariants
namespace LeanVerify
theorem ernest_rutherford_ai_curve_price_nonzero (supply : Nat) :
    ernest_rutherford_aiCurvePrice supply > 0 := by
  unfold ernest_rutherford_aiCurvePrice ernest_rutherford_aiInitialPrice
  omega

theorem ernest_rutherford_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : ernest_rutherford_aiDisburse st caller amt = none := by
  simp [ernest_rutherford_aiDisburse, hAuth]

theorem ernest_rutherford_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : ernest_rutherford_aiDisburse st caller amt = none := by
  unfold ernest_rutherford_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
