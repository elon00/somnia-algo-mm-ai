-- Grounded in somnia-algo-mm-ai (contracts/SOMAMMProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def somnia_algo_mm_aiUnitCostWei : Nat := 100000
def somnia_algo_mm_aiMaxCap : Nat := 10000
def somnia_algo_mm_aiDecimals : Nat := 9
inductive SomniaAlgoMmAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
