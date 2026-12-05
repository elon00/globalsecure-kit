import LeanVerify.Invariants
namespace LeanVerify
theorem globalsecure_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : globalsecure_kitMint st amt val = none := by
  simp [globalsecure_kitMint, hLock]

theorem globalsecure_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * globalsecure_kitUnitCostWei) : globalsecure_kitMint st amt val = none := by
  unfold globalsecure_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem globalsecure_kit_zero_owner_rejected (st : ContractState) :
    globalsecure_kitAcceptOwner st 0 = none := by
  simp [globalsecure_kitAcceptOwner]
end LeanVerify
