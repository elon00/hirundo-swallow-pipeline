import LeanVerify.Correctness
namespace LeanVerify
def hirundo_swallow_pipelineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hirundo_swallow_pipelineMint hirundo_swallow_pipelineInit 2 (2 * hirundo_swallow_pipelineUnitCostWei)).isSome = true := by decide
example : hirundo_swallow_pipelineMint { hirundo_swallow_pipelineInit with locked := 2 } 1 hirundo_swallow_pipelineUnitCostWei = none := by decide
example : hirundo_swallow_pipelineAcceptOwner hirundo_swallow_pipelineInit 0 = none := by decide
end LeanVerify
