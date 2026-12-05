import LeanVerify.Transitions
namespace LeanVerify
def yarnSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yarnMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
