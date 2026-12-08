-- Grounded in qmoosa-botchain (contracts/QBOTToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_botchainUnitCostWei : Nat := 100000
def qmoosa_botchainMaxCap : Nat := 10000
def qmoosa_botchainDecimals : Nat := 9
inductive QmoosaBotchainErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
