import LeanVerify.Invariants
namespace LeanVerify
theorem qarbi_alphafold_alphatensor_web4_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qarbi_alphafold_alphatensor_web4Mint st amt val = none := by
  simp [qarbi_alphafold_alphatensor_web4Mint, hLock]

theorem qarbi_alphafold_alphatensor_web4_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qarbi_alphafold_alphatensor_web4UnitCostWei) : qarbi_alphafold_alphatensor_web4Mint st amt val = none := by
  unfold qarbi_alphafold_alphatensor_web4Mint
  simp [Nat.not_le_of_lt hUnder]

theorem qarbi_alphafold_alphatensor_web4_zero_owner_rejected (st : ContractState) :
    qarbi_alphafold_alphatensor_web4AcceptOwner st 0 = none := by
  simp [qarbi_alphafold_alphatensor_web4AcceptOwner]
end LeanVerify
