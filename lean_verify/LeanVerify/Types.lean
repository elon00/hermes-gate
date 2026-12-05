-- Grounded in hermes-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hermes_gateUnitCostWei : Nat := 100000
def hermes_gateMaxCap : Nat := 10000
def hermes_gateDecimals : Nat := 18
inductive HermesGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
