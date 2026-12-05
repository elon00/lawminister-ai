import LeanVerify.Invariants
namespace LeanVerify
theorem lawminister_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lawminister_aiMint st amt val = none := by
  simp [lawminister_aiMint, hLock]

theorem lawminister_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lawminister_aiUnitCostWei) : lawminister_aiMint st amt val = none := by
  unfold lawminister_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem lawminister_ai_zero_owner_rejected (st : ContractState) :
    lawminister_aiAcceptOwner st 0 = none := by
  simp [lawminister_aiAcceptOwner]
end LeanVerify
