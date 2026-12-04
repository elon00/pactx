import LeanVerify.Correctness
namespace LeanVerify
def pactxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pactxMint pactxInit 2 (2 * pactxUnitCostWei)).isSome = true := by decide
example : pactxMint { pactxInit with locked := 2 } 1 pactxUnitCostWei = none := by decide
example : pactxAcceptOwner pactxInit 0 = none := by decide
end LeanVerify
