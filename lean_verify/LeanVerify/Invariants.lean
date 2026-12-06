import LeanVerify.Transitions
namespace LeanVerify
def taxcalc_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taxcalc_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
