import LeanVerify.Correctness
namespace LeanVerify
def mempoolx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mempoolx_runMint mempoolx_runInit 2 (2 * mempoolx_runUnitCostWei)).isSome = true := by decide
example : mempoolx_runMint { mempoolx_runInit with locked := 2 } 1 mempoolx_runUnitCostWei = none := by decide
example : mempoolx_runAcceptOwner mempoolx_runInit 0 = none := by decide
end LeanVerify
