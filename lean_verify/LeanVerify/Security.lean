import LeanVerify.Invariants
namespace LeanVerify
theorem wardenx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wardenx_runMint st amt val = none := by
  simp [wardenx_runMint, hLock]

theorem wardenx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wardenx_runUnitCostWei) : wardenx_runMint st amt val = none := by
  unfold wardenx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem wardenx_run_zero_owner_rejected (st : ContractState) :
    wardenx_runAcceptOwner st 0 = none := by
  simp [wardenx_runAcceptOwner]
end LeanVerify
