import LeanVerify.Invariants
namespace LeanVerify
theorem bountyx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bountyxMint st amt val = none := by
  simp [bountyxMint, hLock]

theorem bountyx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bountyxUnitCostWei) : bountyxMint st amt val = none := by
  unfold bountyxMint
  simp [Nat.not_le_of_lt hUnder]

theorem bountyx_zero_owner_rejected (st : ContractState) :
    bountyxAcceptOwner st 0 = none := by
  simp [bountyxAcceptOwner]
end LeanVerify
