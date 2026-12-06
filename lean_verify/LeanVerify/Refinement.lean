import LeanVerify.Correctness
namespace LeanVerify
def tourney_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tourney_gateMint tourney_gateInit 2 (2 * tourney_gateUnitCostWei)).isSome = true := by decide
example : tourney_gateMint { tourney_gateInit with locked := 2 } 1 tourney_gateUnitCostWei = none := by decide
example : tourney_gateAcceptOwner tourney_gateInit 0 = none := by decide
end LeanVerify
