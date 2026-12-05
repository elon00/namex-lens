import LeanVerify.Transitions
namespace LeanVerify
def namex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= namex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
