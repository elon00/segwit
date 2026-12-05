import LeanVerify.Invariants
namespace LeanVerify
theorem segwit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : segwitMint st amt val = none := by
  simp [segwitMint, hLock]

theorem segwit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * segwitUnitCostWei) : segwitMint st amt val = none := by
  unfold segwitMint
  simp [Nat.not_le_of_lt hUnder]

theorem segwit_zero_owner_rejected (st : ContractState) :
    segwitAcceptOwner st 0 = none := by
  simp [segwitAcceptOwner]
end LeanVerify
