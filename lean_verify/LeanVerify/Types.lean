-- Grounded in aquila-apex-watcher (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def aquila_apex_watcherUnitCostWei : Nat := 100000
def aquila_apex_watcherMaxCap : Nat := 10000
def aquila_apex_watcherDecimals : Nat := 18
inductive AquilaApexWatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
