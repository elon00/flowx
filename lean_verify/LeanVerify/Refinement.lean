import LeanVerify.Correctness
namespace LeanVerify
def flowxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flowxMint flowxInit 2 (2 * flowxUnitCostWei)).isSome = true := by decide
example : flowxMint { flowxInit with locked := 2 } 1 flowxUnitCostWei = none := by decide
example : flowxAcceptOwner flowxInit 0 = none := by decide
end LeanVerify
