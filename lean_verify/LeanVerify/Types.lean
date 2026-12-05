-- Grounded in yarn (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yarnUnitCostWei : Nat := 1
def yarnMaxCap : Nat := 10000
def yarnDecimals : Nat := 9
inductive YarnErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
