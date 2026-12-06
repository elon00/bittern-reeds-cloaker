import LeanVerify.Invariants
namespace LeanVerify
theorem bittern_reeds_cloaker_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bittern_reeds_cloakerMint st amt val = none := by
  simp [bittern_reeds_cloakerMint, hLock]

theorem bittern_reeds_cloaker_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bittern_reeds_cloakerUnitCostWei) : bittern_reeds_cloakerMint st amt val = none := by
  unfold bittern_reeds_cloakerMint
  simp [Nat.not_le_of_lt hUnder]

theorem bittern_reeds_cloaker_zero_owner_rejected (st : ContractState) :
    bittern_reeds_cloakerAcceptOwner st 0 = none := by
  simp [bittern_reeds_cloakerAcceptOwner]
end LeanVerify
