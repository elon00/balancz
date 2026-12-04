import LeanVerify.Transitions
namespace LeanVerify
def balanczSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= balanczMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
