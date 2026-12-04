import LeanVerify.Invariants
namespace LeanVerify
theorem steel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : steelMint st amt val = none := by
  simp [steelMint, hLock]

theorem steel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * steelUnitCostWei) : steelMint st amt val = none := by
  unfold steelMint
  simp [Nat.not_le_of_lt hUnder]

theorem steel_zero_owner_rejected (st : ContractState) :
    steelAcceptOwner st 0 = none := by
  simp [steelAcceptOwner]
end LeanVerify
