import LeanVerify.Invariants
namespace LeanVerify
theorem mario_molina_ai_curve_price_nonzero (supply : Nat) :
    mario_molina_aiCurvePrice supply > 0 := by
  unfold mario_molina_aiCurvePrice mario_molina_aiInitialPrice
  omega

theorem mario_molina_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : mario_molina_aiDisburse st caller amt = none := by
  simp [mario_molina_aiDisburse, hAuth]

theorem mario_molina_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : mario_molina_aiDisburse st caller amt = none := by
  unfold mario_molina_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
