import LeanVerify.Invariants
namespace LeanVerify
theorem curiosity_chemcam_parser_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curiosity_chemcam_parserMint st amt val = none := by
  simp [curiosity_chemcam_parserMint, hLock]

theorem curiosity_chemcam_parser_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curiosity_chemcam_parserUnitCostWei) : curiosity_chemcam_parserMint st amt val = none := by
  unfold curiosity_chemcam_parserMint
  simp [Nat.not_le_of_lt hUnder]

theorem curiosity_chemcam_parser_zero_owner_rejected (st : ContractState) :
    curiosity_chemcam_parserAcceptOwner st 0 = none := by
  simp [curiosity_chemcam_parserAcceptOwner]
end LeanVerify
