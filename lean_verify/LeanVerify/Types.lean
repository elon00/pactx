-- Grounded in pactx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pactxUnitCostWei : Nat := 1
def pactxMaxCap : Nat := 10000
def pactxDecimals : Nat := 9
inductive PactxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
