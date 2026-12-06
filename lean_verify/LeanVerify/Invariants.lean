import LeanVerify.Transitions
namespace LeanVerify
def primordial_baryon_genesisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= primordial_baryon_genesisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
