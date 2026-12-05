-- Grounded in mempoolx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mempoolx_runUnitCostWei : Nat := 100000
def mempoolx_runMaxCap : Nat := 10000
def mempoolx_runDecimals : Nat := 18
inductive MempoolxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
