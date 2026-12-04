import LeanVerify.Invariants
namespace LeanVerify
theorem covertx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : covertxMint st amt val = none := by
  simp [covertxMint, hLock]

theorem covertx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * covertxUnitCostWei) : covertxMint st amt val = none := by
  unfold covertxMint
  simp [Nat.not_le_of_lt hUnder]

theorem covertx_zero_owner_rejected (st : ContractState) :
    covertxAcceptOwner st 0 = none := by
  simp [covertxAcceptOwner]
end LeanVerify
