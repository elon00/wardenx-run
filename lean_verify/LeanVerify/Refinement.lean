import LeanVerify.Correctness
namespace LeanVerify
def wardenx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wardenx_runMint wardenx_runInit 2 (2 * wardenx_runUnitCostWei)).isSome = true := by decide
example : wardenx_runMint { wardenx_runInit with locked := 2 } 1 wardenx_runUnitCostWei = none := by decide
example : wardenx_runAcceptOwner wardenx_runInit 0 = none := by decide
end LeanVerify
