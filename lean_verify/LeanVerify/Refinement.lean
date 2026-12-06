import LeanVerify.Correctness
namespace LeanVerify
def dendrite_branching_filterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dendrite_branching_filterMint dendrite_branching_filterInit 2 (2 * dendrite_branching_filterUnitCostWei)).isSome = true := by decide
example : dendrite_branching_filterMint { dendrite_branching_filterInit with locked := 2 } 1 dendrite_branching_filterUnitCostWei = none := by decide
example : dendrite_branching_filterAcceptOwner dendrite_branching_filterInit 0 = none := by decide
end LeanVerify
