import LeanVerify.Invariants
namespace LeanVerify
theorem spitzer_infrared_tracer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spitzer_infrared_tracerMint st amt val = none := by
  simp [spitzer_infrared_tracerMint, hLock]

theorem spitzer_infrared_tracer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spitzer_infrared_tracerUnitCostWei) : spitzer_infrared_tracerMint st amt val = none := by
  unfold spitzer_infrared_tracerMint
  simp [Nat.not_le_of_lt hUnder]

theorem spitzer_infrared_tracer_zero_owner_rejected (st : ContractState) :
    spitzer_infrared_tracerAcceptOwner st 0 = none := by
  simp [spitzer_infrared_tracerAcceptOwner]
end LeanVerify
