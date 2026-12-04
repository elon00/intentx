import LeanVerify.Invariants
namespace LeanVerify
theorem intentx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : intentxMint st amt val = none := by
  simp [intentxMint, hLock]

theorem intentx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * intentxUnitCostWei) : intentxMint st amt val = none := by
  unfold intentxMint
  simp [Nat.not_le_of_lt hUnder]

theorem intentx_zero_owner_rejected (st : ContractState) :
    intentxAcceptOwner st 0 = none := by
  simp [intentxAcceptOwner]
end LeanVerify
