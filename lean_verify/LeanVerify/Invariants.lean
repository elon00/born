import LeanVerify.Transitions
namespace LeanVerify
def bornSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bornMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
