import LeanVerify.Correctness
namespace LeanVerify
def aquila_apex_watcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aquila_apex_watcherMint aquila_apex_watcherInit 2 (2 * aquila_apex_watcherUnitCostWei)).isSome = true := by decide
example : aquila_apex_watcherMint { aquila_apex_watcherInit with locked := 2 } 1 aquila_apex_watcherUnitCostWei = none := by decide
example : aquila_apex_watcherAcceptOwner aquila_apex_watcherInit 0 = none := by decide
end LeanVerify
