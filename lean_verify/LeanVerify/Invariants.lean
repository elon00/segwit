import LeanVerify.Transitions
namespace LeanVerify
def segwitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= segwitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
