import LeanVerify.Invariants
namespace LeanVerify
theorem hermes_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hermes_gateMint st amt val = none := by
  simp [hermes_gateMint, hLock]

theorem hermes_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hermes_gateUnitCostWei) : hermes_gateMint st amt val = none := by
  unfold hermes_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem hermes_gate_zero_owner_rejected (st : ContractState) :
    hermes_gateAcceptOwner st 0 = none := by
  simp [hermes_gateAcceptOwner]
end LeanVerify
