import LeanVerify.Invariants
namespace LeanVerify
theorem accrue_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : accrueMint st amt val = none := by
  simp [accrueMint, hLock]

theorem accrue_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * accrueUnitCostWei) : accrueMint st amt val = none := by
  unfold accrueMint
  simp [Nat.not_le_of_lt hUnder]

theorem accrue_zero_owner_rejected (st : ContractState) :
    accrueAcceptOwner st 0 = none := by
  simp [accrueAcceptOwner]
end LeanVerify
