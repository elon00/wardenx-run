import LeanVerify.Transitions
namespace LeanVerify
def wardenx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wardenx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
