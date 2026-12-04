import LeanVerify.Transitions
namespace LeanVerify
def accrueSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= accrueMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
