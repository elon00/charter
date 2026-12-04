import LeanVerify.Transitions
namespace LeanVerify
def charterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= charterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
