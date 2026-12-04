import LeanVerify.Correctness
namespace LeanVerify
def intentxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (intentxMint intentxInit 2 (2 * intentxUnitCostWei)).isSome = true := by decide
example : intentxMint { intentxInit with locked := 2 } 1 intentxUnitCostWei = none := by decide
example : intentxAcceptOwner intentxInit 0 = none := by decide
end LeanVerify
