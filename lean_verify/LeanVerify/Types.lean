-- Grounded in eulerq (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eulerqUnitCostWei : Nat := 1
def eulerqMaxCap : Nat := 10000
def eulerqDecimals : Nat := 9
inductive EulerqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
