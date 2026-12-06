import LeanVerify.Invariants
namespace LeanVerify
theorem hirundo_swallow_pipeline_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hirundo_swallow_pipelineMint st amt val = none := by
  simp [hirundo_swallow_pipelineMint, hLock]

theorem hirundo_swallow_pipeline_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hirundo_swallow_pipelineUnitCostWei) : hirundo_swallow_pipelineMint st amt val = none := by
  unfold hirundo_swallow_pipelineMint
  simp [Nat.not_le_of_lt hUnder]

theorem hirundo_swallow_pipeline_zero_owner_rejected (st : ContractState) :
    hirundo_swallow_pipelineAcceptOwner st 0 = none := by
  simp [hirundo_swallow_pipelineAcceptOwner]
end LeanVerify
