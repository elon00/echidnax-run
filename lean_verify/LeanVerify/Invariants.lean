import LeanVerify.Transitions
namespace LeanVerify
def echidnax_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= echidnax_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
