-- Grounded in rhyme (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rhymeUnitCostWei : Nat := 1
def rhymeMaxCap : Nat := 10000
def rhymeDecimals : Nat := 9
inductive RhymeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
