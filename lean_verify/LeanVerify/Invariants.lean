import LeanVerify.Transitions
namespace LeanVerify
def echidnax_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= echidnax_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
