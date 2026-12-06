import LeanVerify.Invariants
namespace LeanVerify
theorem primordial_baryon_genesis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : primordial_baryon_genesisMint st amt val = none := by
  simp [primordial_baryon_genesisMint, hLock]

theorem primordial_baryon_genesis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * primordial_baryon_genesisUnitCostWei) : primordial_baryon_genesisMint st amt val = none := by
  unfold primordial_baryon_genesisMint
  simp [Nat.not_le_of_lt hUnder]

theorem primordial_baryon_genesis_zero_owner_rejected (st : ContractState) :
    primordial_baryon_genesisAcceptOwner st 0 = none := by
  simp [primordial_baryon_genesisAcceptOwner]
end LeanVerify
