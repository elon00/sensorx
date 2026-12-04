-- Grounded in sensorx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sensorxUnitCostWei : Nat := 100000
def sensorxMaxCap : Nat := 10000
def sensorxDecimals : Nat := 18
inductive SensorxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
