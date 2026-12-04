-- Grounded in quadratix (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quadratixUnitCostWei : Nat := 100000
def quadratixMaxCap : Nat := 10000
def quadratixDecimals : Nat := 18
inductive QuadratixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
