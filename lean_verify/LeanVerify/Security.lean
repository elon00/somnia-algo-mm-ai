import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_algo_mm_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_algo_mm_aiMint st amt val = none := by
  simp [somnia_algo_mm_aiMint, hLock]

theorem somnia_algo_mm_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_algo_mm_aiUnitCostWei) : somnia_algo_mm_aiMint st amt val = none := by
  unfold somnia_algo_mm_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_algo_mm_ai_zero_owner_rejected (st : ContractState) :
    somnia_algo_mm_aiAcceptOwner st 0 = none := by
  simp [somnia_algo_mm_aiAcceptOwner]
end LeanVerify
