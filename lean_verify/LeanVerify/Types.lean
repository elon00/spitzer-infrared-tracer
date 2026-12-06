-- Grounded in spitzer-infrared-tracer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spitzer_infrared_tracerUnitCostWei : Nat := 100000
def spitzer_infrared_tracerMaxCap : Nat := 10000
def spitzer_infrared_tracerDecimals : Nat := 18
inductive SpitzerInfraredTracerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
