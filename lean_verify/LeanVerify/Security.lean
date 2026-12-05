import LeanVerify.Invariants
namespace LeanVerify
theorem trustz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : trustzMint st amt val = none := by
  simp [trustzMint, hLock]

theorem trustz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * trustzUnitCostWei) : trustzMint st amt val = none := by
  unfold trustzMint
  simp [Nat.not_le_of_lt hUnder]

theorem trustz_zero_owner_rejected (st : ContractState) :
    trustzAcceptOwner st 0 = none := by
  simp [trustzAcceptOwner]
end LeanVerify
