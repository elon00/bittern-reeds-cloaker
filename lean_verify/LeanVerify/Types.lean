-- Grounded in bittern-reeds-cloaker (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bittern_reeds_cloakerUnitCostWei : Nat := 100000
def bittern_reeds_cloakerMaxCap : Nat := 10000
def bittern_reeds_cloakerDecimals : Nat := 18
inductive BitternReedsCloakerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
