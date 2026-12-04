import LeanVerify.State
namespace LeanVerify
def qarbi_alphafold_alphatensor_web4Mint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * qarbi_alphafold_alphatensor_web4UnitCostWei then none
  else if st.totalSupply + amount > qarbi_alphafold_alphatensor_web4MaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def qarbi_alphafold_alphatensor_web4AcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
