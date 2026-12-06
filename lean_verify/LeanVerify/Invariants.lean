import LeanVerify.Transitions
namespace LeanVerify
def hirundo_swallow_pipelineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hirundo_swallow_pipelineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
