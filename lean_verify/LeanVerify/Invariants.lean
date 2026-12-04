import LeanVerify.Transitions
namespace LeanVerify
def flowxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flowxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
