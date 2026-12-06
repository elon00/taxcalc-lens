import LeanVerify.Correctness
namespace LeanVerify
def taxcalc_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taxcalc_lensMint taxcalc_lensInit 2 (2 * taxcalc_lensUnitCostWei)).isSome = true := by decide
example : taxcalc_lensMint { taxcalc_lensInit with locked := 2 } 1 taxcalc_lensUnitCostWei = none := by decide
example : taxcalc_lensAcceptOwner taxcalc_lensInit 0 = none := by decide
end LeanVerify
