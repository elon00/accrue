-- Grounded in accrue (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def accrueUnitCostWei : Nat := 100000
def accrueMaxCap : Nat := 10000
def accrueDecimals : Nat := 9
inductive AccrueErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
