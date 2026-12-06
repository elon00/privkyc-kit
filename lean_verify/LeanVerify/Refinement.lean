import LeanVerify.Correctness
namespace LeanVerify
def privkyc_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (privkyc_kitMint privkyc_kitInit 2 (2 * privkyc_kitUnitCostWei)).isSome = true := by decide
example : privkyc_kitMint { privkyc_kitInit with locked := 2 } 1 privkyc_kitUnitCostWei = none := by decide
example : privkyc_kitAcceptOwner privkyc_kitInit 0 = none := by decide
end LeanVerify
