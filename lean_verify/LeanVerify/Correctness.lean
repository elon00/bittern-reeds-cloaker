import LeanVerify.Security
namespace LeanVerify
theorem bittern_reeds_cloaker_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bittern_reeds_cloakerMint st amt val = some st') :
    st'.totalSupply <= bittern_reeds_cloakerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bittern_reeds_cloakerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bittern_reeds_cloaker_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bittern_reeds_cloakerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bittern_reeds_cloakerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
