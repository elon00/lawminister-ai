import LeanVerify.Transitions
namespace LeanVerify
def lawminister_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lawminister_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
