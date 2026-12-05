-- Grounded in steel (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def steelUnitCostWei : Nat := 1
def steelMaxCap : Nat := 10000
def steelDecimals : Nat := 9
inductive SteelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
