-- Grounded in trustz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def trustzUnitCostWei : Nat := 1
def trustzMaxCap : Nat := 10000
def trustzDecimals : Nat := 9
inductive TrustzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
