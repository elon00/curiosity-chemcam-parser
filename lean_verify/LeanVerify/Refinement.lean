import LeanVerify.Correctness
namespace LeanVerify
def curiosity_chemcam_parserInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curiosity_chemcam_parserMint curiosity_chemcam_parserInit 2 (2 * curiosity_chemcam_parserUnitCostWei)).isSome = true := by decide
example : curiosity_chemcam_parserMint { curiosity_chemcam_parserInit with locked := 2 } 1 curiosity_chemcam_parserUnitCostWei = none := by decide
example : curiosity_chemcam_parserAcceptOwner curiosity_chemcam_parserInit 0 = none := by decide
end LeanVerify
