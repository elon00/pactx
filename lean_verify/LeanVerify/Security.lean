import LeanVerify.Invariants
namespace LeanVerify
theorem pactx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pactxMint st amt val = none := by
  simp [pactxMint, hLock]

theorem pactx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pactxUnitCostWei) : pactxMint st amt val = none := by
  unfold pactxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pactx_zero_owner_rejected (st : ContractState) :
    pactxAcceptOwner st 0 = none := by
  simp [pactxAcceptOwner]
end LeanVerify
