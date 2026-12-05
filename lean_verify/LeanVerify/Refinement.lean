import LeanVerify.Correctness
namespace LeanVerify
def namex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (namex_lensMint namex_lensInit 2 (2 * namex_lensUnitCostWei)).isSome = true := by decide
example : namex_lensMint { namex_lensInit with locked := 2 } 1 namex_lensUnitCostWei = none := by decide
example : namex_lensAcceptOwner namex_lensInit 0 = none := by decide
end LeanVerify
