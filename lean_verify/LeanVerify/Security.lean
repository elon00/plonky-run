import LeanVerify.Invariants
namespace LeanVerify
theorem plonky_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : plonky_runMint st amt val = none := by
  simp [plonky_runMint, hLock]

theorem plonky_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * plonky_runUnitCostWei) : plonky_runMint st amt val = none := by
  unfold plonky_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem plonky_run_zero_owner_rejected (st : ContractState) :
    plonky_runAcceptOwner st 0 = none := by
  simp [plonky_runAcceptOwner]
end LeanVerify
