import LeanVerify.Invariants
namespace LeanVerify
theorem tourney_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tourney_gateMint st amt val = none := by
  simp [tourney_gateMint, hLock]

theorem tourney_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tourney_gateUnitCostWei) : tourney_gateMint st amt val = none := by
  unfold tourney_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem tourney_gate_zero_owner_rejected (st : ContractState) :
    tourney_gateAcceptOwner st 0 = none := by
  simp [tourney_gateAcceptOwner]
end LeanVerify
