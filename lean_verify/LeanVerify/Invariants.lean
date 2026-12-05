import LeanVerify.Transitions
namespace LeanVerify
def ventxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ventxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
