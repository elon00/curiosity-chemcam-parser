import LeanVerify.State
namespace LeanVerify
def curiosity_chemcam_parserMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * curiosity_chemcam_parserUnitCostWei then none
  else if st.totalSupply + amount > curiosity_chemcam_parserMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def curiosity_chemcam_parserAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
