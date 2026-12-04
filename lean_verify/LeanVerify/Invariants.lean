import LeanVerify.Transitions
namespace LeanVerify
def sensorxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sensorxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
