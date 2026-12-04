import LeanVerify.Invariants
namespace LeanVerify
theorem flowx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flowxMint st amt val = none := by
  simp [flowxMint, hLock]

theorem flowx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flowxUnitCostWei) : flowxMint st amt val = none := by
  unfold flowxMint
  simp [Nat.not_le_of_lt hUnder]

theorem flowx_zero_owner_rejected (st : ContractState) :
    flowxAcceptOwner st 0 = none := by
  simp [flowxAcceptOwner]
end LeanVerify
