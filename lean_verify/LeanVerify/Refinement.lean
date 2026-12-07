import LeanVerify.Correctness
namespace LeanVerify
def spitzer_infrared_tracerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spitzer_infrared_tracerMint spitzer_infrared_tracerInit 2 (2 * spitzer_infrared_tracerUnitCostWei)).isSome = true := by decide
example : spitzer_infrared_tracerMint { spitzer_infrared_tracerInit with locked := 2 } 1 spitzer_infrared_tracerUnitCostWei = none := by decide
example : spitzer_infrared_tracerAcceptOwner spitzer_infrared_tracerInit 0 = none := by decide
end LeanVerify
