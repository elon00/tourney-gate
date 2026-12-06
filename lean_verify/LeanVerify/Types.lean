-- Grounded in tourney-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tourney_gateUnitCostWei : Nat := 100000
def tourney_gateMaxCap : Nat := 10000
def tourney_gateDecimals : Nat := 18
inductive TourneyGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
