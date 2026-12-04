import LeanVerify.Correctness
namespace LeanVerify
def charterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (charterMint charterInit 2 (2 * charterUnitCostWei)).isSome = true := by decide
example : charterMint { charterInit with locked := 2 } 1 charterUnitCostWei = none := by decide
example : charterAcceptOwner charterInit 0 = none := by decide
end LeanVerify
