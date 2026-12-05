import LeanVerify.Correctness
namespace LeanVerify
def echidnax_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (echidnax_gateMint echidnax_gateInit 2 (2 * echidnax_gateUnitCostWei)).isSome = true := by decide
example : echidnax_gateMint { echidnax_gateInit with locked := 2 } 1 echidnax_gateUnitCostWei = none := by decide
example : echidnax_gateAcceptOwner echidnax_gateInit 0 = none := by decide
end LeanVerify
