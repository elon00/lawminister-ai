-- Grounded in lawminister-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def lawminister_aiUnitCostWei : Nat := 1
def lawminister_aiMaxCap : Nat := 10000
def lawminister_aiDecimals : Nat := 9
inductive LawministerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
