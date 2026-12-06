import LeanVerify.Security
namespace LeanVerify
theorem moravec_paradox_resolver_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : moravec_paradox_resolverMint st amt val = some st') :
    st'.totalSupply <= moravec_paradox_resolverMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold moravec_paradox_resolverMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem moravec_paradox_resolver_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : moravec_paradox_resolverMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold moravec_paradox_resolverMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
