import LeanVerify.Transitions
namespace LeanVerify
def hermes_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hermes_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
