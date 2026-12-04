-- Grounded in flowx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flowxUnitCostWei : Nat := 1
def flowxMaxCap : Nat := 10000
def flowxDecimals : Nat := 9
inductive FlowxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
