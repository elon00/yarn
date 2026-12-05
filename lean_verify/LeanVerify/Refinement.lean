import LeanVerify.Correctness
namespace LeanVerify
def yarnInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yarnMint yarnInit 2 (2 * yarnUnitCostWei)).isSome = true := by decide
example : yarnMint { yarnInit with locked := 2 } 1 yarnUnitCostWei = none := by decide
example : yarnAcceptOwner yarnInit 0 = none := by decide
end LeanVerify
