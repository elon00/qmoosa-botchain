import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_botchainInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_botchainMint qmoosa_botchainInit 2 (2 * qmoosa_botchainUnitCostWei)).isSome = true := by decide
example : qmoosa_botchainMint { qmoosa_botchainInit with locked := 2 } 1 qmoosa_botchainUnitCostWei = none := by decide
example : qmoosa_botchainAcceptOwner qmoosa_botchainInit 0 = none := by decide
end LeanVerify
