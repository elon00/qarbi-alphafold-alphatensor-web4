import LeanVerify.Correctness
namespace LeanVerify
def qarbi_alphafold_alphatensor_web4Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qarbi_alphafold_alphatensor_web4Mint qarbi_alphafold_alphatensor_web4Init 2 (2 * qarbi_alphafold_alphatensor_web4UnitCostWei)).isSome = true := by decide
example : qarbi_alphafold_alphatensor_web4Mint { qarbi_alphafold_alphatensor_web4Init with locked := 2 } 1 qarbi_alphafold_alphatensor_web4UnitCostWei = none := by decide
example : qarbi_alphafold_alphatensor_web4AcceptOwner qarbi_alphafold_alphatensor_web4Init 0 = none := by decide
end LeanVerify
