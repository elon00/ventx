-- Grounded in ventx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ventxUnitCostWei : Nat := 1
def ventxMaxCap : Nat := 10000
def ventxDecimals : Nat := 9
inductive VentxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
