import LeanVerify.Correctness
namespace LeanVerify
def rhymeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rhymeMint rhymeInit 2 (2 * rhymeUnitCostWei)).isSome = true := by decide
example : rhymeMint { rhymeInit with locked := 2 } 1 rhymeUnitCostWei = none := by decide
example : rhymeAcceptOwner rhymeInit 0 = none := by decide
end LeanVerify
