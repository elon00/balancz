-- Grounded in balancz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def balanczUnitCostWei : Nat := 1
def balanczMaxCap : Nat := 10000
def balanczDecimals : Nat := 9
inductive BalanczErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
