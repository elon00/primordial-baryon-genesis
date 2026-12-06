import LeanVerify.Correctness
namespace LeanVerify
def primordial_baryon_genesisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (primordial_baryon_genesisMint primordial_baryon_genesisInit 2 (2 * primordial_baryon_genesisUnitCostWei)).isSome = true := by decide
example : primordial_baryon_genesisMint { primordial_baryon_genesisInit with locked := 2 } 1 primordial_baryon_genesisUnitCostWei = none := by decide
example : primordial_baryon_genesisAcceptOwner primordial_baryon_genesisInit 0 = none := by decide
end LeanVerify
