import LeanVerify.Correctness
namespace LeanVerify
def echidnax_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (echidnax_runMint echidnax_runInit 2 (2 * echidnax_runUnitCostWei)).isSome = true := by decide
example : echidnax_runMint { echidnax_runInit with locked := 2 } 1 echidnax_runUnitCostWei = none := by decide
example : echidnax_runAcceptOwner echidnax_runInit 0 = none := by decide
end LeanVerify
