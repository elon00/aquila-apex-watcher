import LeanVerify.Transitions
namespace LeanVerify
def aquila_apex_watcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aquila_apex_watcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
