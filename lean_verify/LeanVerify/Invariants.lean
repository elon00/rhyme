import LeanVerify.Transitions
namespace LeanVerify
def rhymeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rhymeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
