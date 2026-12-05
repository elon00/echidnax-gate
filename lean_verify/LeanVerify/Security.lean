import LeanVerify.Invariants
namespace LeanVerify
theorem echidnax_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : echidnax_gateMint st amt val = none := by
  simp [echidnax_gateMint, hLock]

theorem echidnax_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * echidnax_gateUnitCostWei) : echidnax_gateMint st amt val = none := by
  unfold echidnax_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem echidnax_gate_zero_owner_rejected (st : ContractState) :
    echidnax_gateAcceptOwner st 0 = none := by
  simp [echidnax_gateAcceptOwner]
end LeanVerify
