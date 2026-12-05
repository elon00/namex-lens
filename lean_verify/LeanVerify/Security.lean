import LeanVerify.Invariants
namespace LeanVerify
theorem namex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : namex_lensMint st amt val = none := by
  simp [namex_lensMint, hLock]

theorem namex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * namex_lensUnitCostWei) : namex_lensMint st amt val = none := by
  unfold namex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem namex_lens_zero_owner_rejected (st : ContractState) :
    namex_lensAcceptOwner st 0 = none := by
  simp [namex_lensAcceptOwner]
end LeanVerify
