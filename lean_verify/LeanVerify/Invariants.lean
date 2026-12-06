import LeanVerify.Transitions
namespace LeanVerify
def somnia_algo_mm_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_algo_mm_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
