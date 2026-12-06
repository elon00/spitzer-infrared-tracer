import LeanVerify.Transitions
namespace LeanVerify
def spitzer_infrared_tracerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spitzer_infrared_tracerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
