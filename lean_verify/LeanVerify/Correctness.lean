import LeanVerify.Security
namespace LeanVerify
theorem hirundo_swallow_pipeline_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hirundo_swallow_pipelineMint st amt val = some st') :
    st'.totalSupply <= hirundo_swallow_pipelineMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hirundo_swallow_pipelineMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hirundo_swallow_pipeline_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hirundo_swallow_pipelineMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hirundo_swallow_pipelineMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
