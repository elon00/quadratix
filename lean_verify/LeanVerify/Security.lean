import LeanVerify.Invariants
namespace LeanVerify
theorem quadratix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quadratixMint st amt val = none := by
  simp [quadratixMint, hLock]

theorem quadratix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quadratixUnitCostWei) : quadratixMint st amt val = none := by
  unfold quadratixMint
  simp [Nat.not_le_of_lt hUnder]

theorem quadratix_zero_owner_rejected (st : ContractState) :
    quadratixAcceptOwner st 0 = none := by
  simp [quadratixAcceptOwner]
end LeanVerify
