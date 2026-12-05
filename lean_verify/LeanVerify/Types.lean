-- Grounded in globalsecure-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def globalsecure_kitUnitCostWei : Nat := 100000
def globalsecure_kitMaxCap : Nat := 10000
def globalsecure_kitDecimals : Nat := 18
inductive GlobalsecureKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
