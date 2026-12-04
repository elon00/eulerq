import LeanVerify.Correctness
namespace LeanVerify
def eulerqInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eulerqMint eulerqInit 2 (2 * eulerqUnitCostWei)).isSome = true := by decide
example : eulerqMint { eulerqInit with locked := 2 } 1 eulerqUnitCostWei = none := by decide
example : eulerqAcceptOwner eulerqInit 0 = none := by decide
end LeanVerify
