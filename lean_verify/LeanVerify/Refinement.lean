import LeanVerify.Correctness
namespace LeanVerify
def bornInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bornMint bornInit 2 (2 * bornUnitCostWei)).isSome = true := by decide
example : bornMint { bornInit with locked := 2 } 1 bornUnitCostWei = none := by decide
example : bornAcceptOwner bornInit 0 = none := by decide
end LeanVerify
