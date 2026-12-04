import LeanVerify.Transitions
namespace LeanVerify
def bountyxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bountyxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
