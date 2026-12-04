import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_botchain_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_botchainMint st amt val = none := by
  simp [qmoosa_botchainMint, hLock]

theorem qmoosa_botchain_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_botchainUnitCostWei) : qmoosa_botchainMint st amt val = none := by
  unfold qmoosa_botchainMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_botchain_zero_owner_rejected (st : ContractState) :
    qmoosa_botchainAcceptOwner st 0 = none := by
  simp [qmoosa_botchainAcceptOwner]
end LeanVerify
