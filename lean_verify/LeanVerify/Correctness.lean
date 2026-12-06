import LeanVerify.Security
namespace LeanVerify
theorem primordial_baryon_genesis_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : primordial_baryon_genesisMint st amt val = some st') :
    st'.totalSupply <= primordial_baryon_genesisMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold primordial_baryon_genesisMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem primordial_baryon_genesis_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : primordial_baryon_genesisMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold primordial_baryon_genesisMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
