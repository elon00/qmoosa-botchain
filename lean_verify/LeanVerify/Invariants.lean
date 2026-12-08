import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_botchainSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_botchainMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
