import LeanVerify.Security
namespace LeanVerify
theorem qarbi_alphafold_alphatensor_web4_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : qarbi_alphafold_alphatensor_web4Mint st amt val = some st') :
    st'.totalSupply <= qarbi_alphafold_alphatensor_web4MaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold qarbi_alphafold_alphatensor_web4Mint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem qarbi_alphafold_alphatensor_web4_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : qarbi_alphafold_alphatensor_web4Mint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold qarbi_alphafold_alphatensor_web4Mint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
