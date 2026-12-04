import LeanVerify.Transitions
namespace LeanVerify
def quadratixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quadratixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
