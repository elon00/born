import LeanVerify.Invariants
namespace LeanVerify
theorem born_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bornMint st amt val = none := by
  simp [bornMint, hLock]

theorem born_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bornUnitCostWei) : bornMint st amt val = none := by
  unfold bornMint
  simp [Nat.not_le_of_lt hUnder]

theorem born_zero_owner_rejected (st : ContractState) :
    bornAcceptOwner st 0 = none := by
  simp [bornAcceptOwner]
end LeanVerify
