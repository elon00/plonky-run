import LeanVerify.Correctness
namespace LeanVerify
def plonky_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (plonky_runMint plonky_runInit 2 (2 * plonky_runUnitCostWei)).isSome = true := by decide
example : plonky_runMint { plonky_runInit with locked := 2 } 1 plonky_runUnitCostWei = none := by decide
example : plonky_runAcceptOwner plonky_runInit 0 = none := by decide
end LeanVerify
