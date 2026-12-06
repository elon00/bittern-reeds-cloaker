import LeanVerify.Transitions
namespace LeanVerify
def bittern_reeds_cloakerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bittern_reeds_cloakerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
