import LeanVerify.Transitions
namespace LeanVerify
def tourney_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tourney_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
