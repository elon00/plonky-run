-- Grounded in plonky-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def plonky_runUnitCostWei : Nat := 100000
def plonky_runMaxCap : Nat := 10000
def plonky_runDecimals : Nat := 18
inductive PlonkyRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
