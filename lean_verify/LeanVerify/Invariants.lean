import LeanVerify.Transitions
namespace LeanVerify
def qarbi_alphafold_alphatensor_web4SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qarbi_alphafold_alphatensor_web4MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
