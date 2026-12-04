import LeanVerify.Correctness
namespace LeanVerify
def quadratixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quadratixMint quadratixInit 2 (2 * quadratixUnitCostWei)).isSome = true := by decide
example : quadratixMint { quadratixInit with locked := 2 } 1 quadratixUnitCostWei = none := by decide
example : quadratixAcceptOwner quadratixInit 0 = none := by decide
end LeanVerify
