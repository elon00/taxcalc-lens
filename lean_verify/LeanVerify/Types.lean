-- Grounded in taxcalc-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taxcalc_lensUnitCostWei : Nat := 100000
def taxcalc_lensMaxCap : Nat := 10000
def taxcalc_lensDecimals : Nat := 18
inductive TaxcalcLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
