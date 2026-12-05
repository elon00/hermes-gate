import LeanVerify.Correctness
namespace LeanVerify
def hermes_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hermes_gateMint hermes_gateInit 2 (2 * hermes_gateUnitCostWei)).isSome = true := by decide
example : hermes_gateMint { hermes_gateInit with locked := 2 } 1 hermes_gateUnitCostWei = none := by decide
example : hermes_gateAcceptOwner hermes_gateInit 0 = none := by decide
end LeanVerify
