import LeanVerify.Transitions
namespace LeanVerify
def eulerqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eulerqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
