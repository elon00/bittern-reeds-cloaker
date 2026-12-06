import LeanVerify.Correctness
namespace LeanVerify
def bittern_reeds_cloakerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bittern_reeds_cloakerMint bittern_reeds_cloakerInit 2 (2 * bittern_reeds_cloakerUnitCostWei)).isSome = true := by decide
example : bittern_reeds_cloakerMint { bittern_reeds_cloakerInit with locked := 2 } 1 bittern_reeds_cloakerUnitCostWei = none := by decide
example : bittern_reeds_cloakerAcceptOwner bittern_reeds_cloakerInit 0 = none := by decide
end LeanVerify
