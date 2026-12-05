import LeanVerify.Transitions
namespace LeanVerify
def steelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= steelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
