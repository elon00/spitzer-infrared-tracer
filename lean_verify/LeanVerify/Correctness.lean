import LeanVerify.Security
namespace LeanVerify
theorem spitzer_infrared_tracer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : spitzer_infrared_tracerMint st amt val = some st') :
    st'.totalSupply <= spitzer_infrared_tracerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold spitzer_infrared_tracerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem spitzer_infrared_tracer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : spitzer_infrared_tracerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold spitzer_infrared_tracerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
