-- Grounded in curiosity-chemcam-parser (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curiosity_chemcam_parserUnitCostWei : Nat := 100000
def curiosity_chemcam_parserMaxCap : Nat := 10000
def curiosity_chemcam_parserDecimals : Nat := 18
inductive CuriosityChemcamParserErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
