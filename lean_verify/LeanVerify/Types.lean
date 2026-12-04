-- Grounded in qarbi-alphafold-alphatensor-web4 (contracts/AlphaComputeRegistry.sol, contracts/QarbiLaunchpad.sol, contracts/QarbiToken.sol, scripts/reality_gate.py)
namespace LeanVerify
def qarbi_alphafold_alphatensor_web4UnitCostWei : Nat := 100000
def qarbi_alphafold_alphatensor_web4MaxCap : Nat := 10000
def qarbi_alphafold_alphatensor_web4Decimals : Nat := 18
inductive QarbiAlphafoldAlphatensorWeb4Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
