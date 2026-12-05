import LeanVerify.Correctness
namespace LeanVerify
def globalsecure_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (globalsecure_kitMint globalsecure_kitInit 2 (2 * globalsecure_kitUnitCostWei)).isSome = true := by decide
example : globalsecure_kitMint { globalsecure_kitInit with locked := 2 } 1 globalsecure_kitUnitCostWei = none := by decide
example : globalsecure_kitAcceptOwner globalsecure_kitInit 0 = none := by decide
end LeanVerify
