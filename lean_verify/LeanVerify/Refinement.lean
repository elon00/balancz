import LeanVerify.Correctness
namespace LeanVerify
def balanczInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (balanczMint balanczInit 2 (2 * balanczUnitCostWei)).isSome = true := by decide
example : balanczMint { balanczInit with locked := 2 } 1 balanczUnitCostWei = none := by decide
example : balanczAcceptOwner balanczInit 0 = none := by decide
end LeanVerify
