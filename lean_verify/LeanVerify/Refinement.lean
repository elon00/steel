import LeanVerify.Correctness
namespace LeanVerify
def steelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (steelMint steelInit 2 (2 * steelUnitCostWei)).isSome = true := by decide
example : steelMint { steelInit with locked := 2 } 1 steelUnitCostWei = none := by decide
example : steelAcceptOwner steelInit 0 = none := by decide
end LeanVerify
