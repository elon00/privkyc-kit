import LeanVerify.Invariants
namespace LeanVerify
theorem privkyc_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privkyc_kitMint st amt val = none := by
  simp [privkyc_kitMint, hLock]

theorem privkyc_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privkyc_kitUnitCostWei) : privkyc_kitMint st amt val = none := by
  unfold privkyc_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem privkyc_kit_zero_owner_rejected (st : ContractState) :
    privkyc_kitAcceptOwner st 0 = none := by
  simp [privkyc_kitAcceptOwner]
end LeanVerify
