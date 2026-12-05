import LeanVerify.Correctness
namespace LeanVerify
def lawminister_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lawminister_aiMint lawminister_aiInit 2 (2 * lawminister_aiUnitCostWei)).isSome = true := by decide
example : lawminister_aiMint { lawminister_aiInit with locked := 2 } 1 lawminister_aiUnitCostWei = none := by decide
example : lawminister_aiAcceptOwner lawminister_aiInit 0 = none := by decide
end LeanVerify
