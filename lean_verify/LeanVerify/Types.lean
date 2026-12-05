-- Grounded in echidnax-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def echidnax_gateUnitCostWei : Nat := 100000
def echidnax_gateMaxCap : Nat := 10000
def echidnax_gateDecimals : Nat := 18
inductive EchidnaxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
