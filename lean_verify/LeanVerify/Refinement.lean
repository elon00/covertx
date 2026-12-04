import LeanVerify.Correctness
namespace LeanVerify
def covertxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (covertxMint covertxInit 2 (2 * covertxUnitCostWei)).isSome = true := by decide
example : covertxMint { covertxInit with locked := 2 } 1 covertxUnitCostWei = none := by decide
example : covertxAcceptOwner covertxInit 0 = none := by decide
end LeanVerify
