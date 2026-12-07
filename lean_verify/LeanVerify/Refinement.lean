import LeanVerify.Correctness
namespace LeanVerify
def moravec_paradox_resolverInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (moravec_paradox_resolverMint moravec_paradox_resolverInit 2 (2 * moravec_paradox_resolverUnitCostWei)).isSome = true := by decide
example : moravec_paradox_resolverMint { moravec_paradox_resolverInit with locked := 2 } 1 moravec_paradox_resolverUnitCostWei = none := by decide
example : moravec_paradox_resolverAcceptOwner moravec_paradox_resolverInit 0 = none := by decide
end LeanVerify
