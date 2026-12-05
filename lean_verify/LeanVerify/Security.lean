import LeanVerify.Invariants
namespace LeanVerify
theorem echidnax_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : echidnax_runMint st amt val = none := by
  simp [echidnax_runMint, hLock]

theorem echidnax_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * echidnax_runUnitCostWei) : echidnax_runMint st amt val = none := by
  unfold echidnax_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem echidnax_run_zero_owner_rejected (st : ContractState) :
    echidnax_runAcceptOwner st 0 = none := by
  simp [echidnax_runAcceptOwner]
end LeanVerify
