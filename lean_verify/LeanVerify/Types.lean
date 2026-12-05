-- Grounded in namex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def namex_lensUnitCostWei : Nat := 100000
def namex_lensMaxCap : Nat := 10000
def namex_lensDecimals : Nat := 18
inductive NamexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
