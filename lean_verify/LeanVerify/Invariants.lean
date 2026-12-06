import LeanVerify.Transitions
namespace LeanVerify
def electrolocation_field_readSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= electrolocation_field_readMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
