import LeanVerify.Invariants
namespace LeanVerify
theorem dendrite_branching_filter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dendrite_branching_filterMint st amt val = none := by
  simp [dendrite_branching_filterMint, hLock]

theorem dendrite_branching_filter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dendrite_branching_filterUnitCostWei) : dendrite_branching_filterMint st amt val = none := by
  unfold dendrite_branching_filterMint
  simp [Nat.not_le_of_lt hUnder]

theorem dendrite_branching_filter_zero_owner_rejected (st : ContractState) :
    dendrite_branching_filterAcceptOwner st 0 = none := by
  simp [dendrite_branching_filterAcceptOwner]
end LeanVerify
