import LeanVerify.Correctness
namespace LeanVerify
def bountyxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bountyxMint bountyxInit 2 (2 * bountyxUnitCostWei)).isSome = true := by decide
example : bountyxMint { bountyxInit with locked := 2 } 1 bountyxUnitCostWei = none := by decide
example : bountyxAcceptOwner bountyxInit 0 = none := by decide
end LeanVerify
