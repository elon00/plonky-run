import LeanVerify.Transitions
namespace LeanVerify
def plonky_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= plonky_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
