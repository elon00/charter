-- Grounded in charter (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def charterUnitCostWei : Nat := 1
def charterMaxCap : Nat := 10000
def charterDecimals : Nat := 9
inductive CharterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
