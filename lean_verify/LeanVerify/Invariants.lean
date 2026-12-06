import LeanVerify.Transitions
namespace LeanVerify
def moravec_paradox_resolverSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= moravec_paradox_resolverMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
