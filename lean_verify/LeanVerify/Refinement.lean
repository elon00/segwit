import LeanVerify.Correctness
namespace LeanVerify
def segwitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (segwitMint segwitInit 2 (2 * segwitUnitCostWei)).isSome = true := by decide
example : segwitMint { segwitInit with locked := 2 } 1 segwitUnitCostWei = none := by decide
example : segwitAcceptOwner segwitInit 0 = none := by decide
end LeanVerify
