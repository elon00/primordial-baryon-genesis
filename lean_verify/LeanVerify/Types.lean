-- Grounded in primordial-baryon-genesis (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def primordial_baryon_genesisUnitCostWei : Nat := 100000
def primordial_baryon_genesisMaxCap : Nat := 10000
def primordial_baryon_genesisDecimals : Nat := 18
inductive PrimordialBaryonGenesisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
