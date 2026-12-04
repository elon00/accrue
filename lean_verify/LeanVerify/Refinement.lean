import LeanVerify.Correctness
namespace LeanVerify
def accrueInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (accrueMint accrueInit 2 (2 * accrueUnitCostWei)).isSome = true := by decide
example : accrueMint { accrueInit with locked := 2 } 1 accrueUnitCostWei = none := by decide
example : accrueAcceptOwner accrueInit 0 = none := by decide
end LeanVerify
