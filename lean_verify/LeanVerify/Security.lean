import LeanVerify.Invariants
namespace LeanVerify
theorem ventx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ventxMint st amt val = none := by
  simp [ventxMint, hLock]

theorem ventx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ventxUnitCostWei) : ventxMint st amt val = none := by
  unfold ventxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ventx_zero_owner_rejected (st : ContractState) :
    ventxAcceptOwner st 0 = none := by
  simp [ventxAcceptOwner]
end LeanVerify
