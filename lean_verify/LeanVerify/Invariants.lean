import LeanVerify.Transitions
namespace LeanVerify
def curiosity_chemcam_parserSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curiosity_chemcam_parserMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
