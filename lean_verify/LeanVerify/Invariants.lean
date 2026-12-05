import LeanVerify.Transitions
namespace LeanVerify
def privkyc_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privkyc_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
