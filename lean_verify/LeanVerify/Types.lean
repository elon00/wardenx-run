-- Grounded in wardenx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wardenx_runUnitCostWei : Nat := 100000
def wardenx_runMaxCap : Nat := 10000
def wardenx_runDecimals : Nat := 18
inductive WardenxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
