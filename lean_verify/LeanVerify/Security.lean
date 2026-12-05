import LeanVerify.Invariants
namespace LeanVerify
theorem yarn_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yarnMint st amt val = none := by
  simp [yarnMint, hLock]

theorem yarn_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yarnUnitCostWei) : yarnMint st amt val = none := by
  unfold yarnMint
  simp [Nat.not_le_of_lt hUnder]

theorem yarn_zero_owner_rejected (st : ContractState) :
    yarnAcceptOwner st 0 = none := by
  simp [yarnAcceptOwner]
end LeanVerify
