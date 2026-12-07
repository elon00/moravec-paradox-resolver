-- Grounded in moravec-paradox-resolver (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def moravec_paradox_resolverUnitCostWei : Nat := 100000
def moravec_paradox_resolverMaxCap : Nat := 10000
def moravec_paradox_resolverDecimals : Nat := 18
inductive MoravecParadoxResolverErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
