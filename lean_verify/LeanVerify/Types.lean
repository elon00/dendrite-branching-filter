-- Grounded in dendrite-branching-filter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dendrite_branching_filterUnitCostWei : Nat := 100000
def dendrite_branching_filterMaxCap : Nat := 10000
def dendrite_branching_filterDecimals : Nat := 18
inductive DendriteBranchingFilterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
