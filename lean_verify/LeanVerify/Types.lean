-- Grounded in intentx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def intentxUnitCostWei : Nat := 100000
def intentxMaxCap : Nat := 10000
def intentxDecimals : Nat := 18
inductive IntentxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
