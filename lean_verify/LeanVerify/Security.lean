import LeanVerify.Invariants
namespace LeanVerify
theorem balancz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : balanczMint st amt val = none := by
  simp [balanczMint, hLock]

theorem balancz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * balanczUnitCostWei) : balanczMint st amt val = none := by
  unfold balanczMint
  simp [Nat.not_le_of_lt hUnder]

theorem balancz_zero_owner_rejected (st : ContractState) :
    balanczAcceptOwner st 0 = none := by
  simp [balanczAcceptOwner]
end LeanVerify
