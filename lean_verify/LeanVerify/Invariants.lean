import LeanVerify.Transitions
namespace LeanVerify
def trustzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= trustzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
