import LeanVerify.Correctness
namespace LeanVerify
def ventxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ventxMint ventxInit 2 (2 * ventxUnitCostWei)).isSome = true := by decide
example : ventxMint { ventxInit with locked := 2 } 1 ventxUnitCostWei = none := by decide
example : ventxAcceptOwner ventxInit 0 = none := by decide
end LeanVerify
