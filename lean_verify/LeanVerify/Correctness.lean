import LeanVerify.Security
namespace LeanVerify
theorem electrolocation_field_read_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : electrolocation_field_readMint st amt val = some st') :
    st'.totalSupply <= electrolocation_field_readMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold electrolocation_field_readMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem electrolocation_field_read_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : electrolocation_field_readMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold electrolocation_field_readMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
