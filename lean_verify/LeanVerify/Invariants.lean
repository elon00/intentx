import LeanVerify.Transitions
namespace LeanVerify
def intentxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= intentxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
