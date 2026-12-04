import LeanVerify.Correctness
namespace LeanVerify
def sensorxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sensorxMint sensorxInit 2 (2 * sensorxUnitCostWei)).isSome = true := by decide
example : sensorxMint { sensorxInit with locked := 2 } 1 sensorxUnitCostWei = none := by decide
example : sensorxAcceptOwner sensorxInit 0 = none := by decide
end LeanVerify
