import LeanVerify.Invariants
namespace LeanVerify
theorem mempoolx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mempoolx_runMint st amt val = none := by
  simp [mempoolx_runMint, hLock]

theorem mempoolx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mempoolx_runUnitCostWei) : mempoolx_runMint st amt val = none := by
  unfold mempoolx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem mempoolx_run_zero_owner_rejected (st : ContractState) :
    mempoolx_runAcceptOwner st 0 = none := by
  simp [mempoolx_runAcceptOwner]
end LeanVerify
