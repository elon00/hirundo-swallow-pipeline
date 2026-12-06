-- Grounded in hirundo-swallow-pipeline (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hirundo_swallow_pipelineUnitCostWei : Nat := 100000
def hirundo_swallow_pipelineMaxCap : Nat := 10000
def hirundo_swallow_pipelineDecimals : Nat := 18
inductive HirundoSwallowPipelineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
