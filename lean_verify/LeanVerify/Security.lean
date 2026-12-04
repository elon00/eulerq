import LeanVerify.Invariants
namespace LeanVerify
theorem eulerq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eulerqMint st amt val = none := by
  simp [eulerqMint, hLock]

theorem eulerq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eulerqUnitCostWei) : eulerqMint st amt val = none := by
  unfold eulerqMint
  simp [Nat.not_le_of_lt hUnder]

theorem eulerq_zero_owner_rejected (st : ContractState) :
    eulerqAcceptOwner st 0 = none := by
  simp [eulerqAcceptOwner]
end LeanVerify
