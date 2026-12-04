import LeanVerify.Invariants
namespace LeanVerify
theorem charter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : charterMint st amt val = none := by
  simp [charterMint, hLock]

theorem charter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * charterUnitCostWei) : charterMint st amt val = none := by
  unfold charterMint
  simp [Nat.not_le_of_lt hUnder]

theorem charter_zero_owner_rejected (st : ContractState) :
    charterAcceptOwner st 0 = none := by
  simp [charterAcceptOwner]
end LeanVerify
