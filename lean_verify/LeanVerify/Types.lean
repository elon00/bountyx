-- Grounded in bountyx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bountyxUnitCostWei : Nat := 100000
def bountyxMaxCap : Nat := 10000
def bountyxDecimals : Nat := 18
inductive BountyxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
