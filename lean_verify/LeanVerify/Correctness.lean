import LeanVerify.Security
namespace LeanVerify
theorem wardenx_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : wardenx_runMint st amt val = some st') :
    st'.totalSupply <= wardenx_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold wardenx_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem wardenx_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : wardenx_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold wardenx_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
