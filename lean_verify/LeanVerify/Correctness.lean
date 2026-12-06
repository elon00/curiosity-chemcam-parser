import LeanVerify.Security
namespace LeanVerify
theorem curiosity_chemcam_parser_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : curiosity_chemcam_parserMint st amt val = some st') :
    st'.totalSupply <= curiosity_chemcam_parserMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold curiosity_chemcam_parserMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem curiosity_chemcam_parser_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : curiosity_chemcam_parserMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold curiosity_chemcam_parserMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
