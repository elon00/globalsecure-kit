import LeanVerify.Transitions
namespace LeanVerify
def globalsecure_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= globalsecure_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
