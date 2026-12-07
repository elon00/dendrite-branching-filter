import LeanVerify.Transitions
namespace LeanVerify
def dendrite_branching_filterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dendrite_branching_filterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
