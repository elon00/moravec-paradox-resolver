import LeanVerify.Invariants
namespace LeanVerify
theorem moravec_paradox_resolver_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : moravec_paradox_resolverMint st amt val = none := by
  simp [moravec_paradox_resolverMint, hLock]

theorem moravec_paradox_resolver_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * moravec_paradox_resolverUnitCostWei) : moravec_paradox_resolverMint st amt val = none := by
  unfold moravec_paradox_resolverMint
  simp [Nat.not_le_of_lt hUnder]

theorem moravec_paradox_resolver_zero_owner_rejected (st : ContractState) :
    moravec_paradox_resolverAcceptOwner st 0 = none := by
  simp [moravec_paradox_resolverAcceptOwner]
end LeanVerify
