import LeanVerify.Invariants
namespace LeanVerify
theorem aquila_apex_watcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aquila_apex_watcherMint st amt val = none := by
  simp [aquila_apex_watcherMint, hLock]

theorem aquila_apex_watcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aquila_apex_watcherUnitCostWei) : aquila_apex_watcherMint st amt val = none := by
  unfold aquila_apex_watcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem aquila_apex_watcher_zero_owner_rejected (st : ContractState) :
    aquila_apex_watcherAcceptOwner st 0 = none := by
  simp [aquila_apex_watcherAcceptOwner]
end LeanVerify
