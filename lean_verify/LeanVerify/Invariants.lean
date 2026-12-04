import LeanVerify.Transitions
namespace LeanVerify
def pactxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pactxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
