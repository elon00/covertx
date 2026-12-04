import LeanVerify.Transitions
namespace LeanVerify
def covertxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= covertxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
