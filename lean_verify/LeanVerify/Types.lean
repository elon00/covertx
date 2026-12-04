-- Grounded in covertx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def covertxUnitCostWei : Nat := 1
def covertxMaxCap : Nat := 10000
def covertxDecimals : Nat := 9
inductive CovertxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
