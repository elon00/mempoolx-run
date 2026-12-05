import LeanVerify.Transitions
namespace LeanVerify
def mempoolx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mempoolx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
