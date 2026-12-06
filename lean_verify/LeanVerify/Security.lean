import LeanVerify.Invariants
namespace LeanVerify
theorem taxcalc_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taxcalc_lensMint st amt val = none := by
  simp [taxcalc_lensMint, hLock]

theorem taxcalc_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taxcalc_lensUnitCostWei) : taxcalc_lensMint st amt val = none := by
  unfold taxcalc_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem taxcalc_lens_zero_owner_rejected (st : ContractState) :
    taxcalc_lensAcceptOwner st 0 = none := by
  simp [taxcalc_lensAcceptOwner]
end LeanVerify
