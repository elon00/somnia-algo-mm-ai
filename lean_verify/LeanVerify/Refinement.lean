import LeanVerify.Correctness
namespace LeanVerify
def somnia_algo_mm_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_algo_mm_aiMint somnia_algo_mm_aiInit 2 (2 * somnia_algo_mm_aiUnitCostWei)).isSome = true := by decide
example : somnia_algo_mm_aiMint { somnia_algo_mm_aiInit with locked := 2 } 1 somnia_algo_mm_aiUnitCostWei = none := by decide
example : somnia_algo_mm_aiAcceptOwner somnia_algo_mm_aiInit 0 = none := by decide
end LeanVerify
