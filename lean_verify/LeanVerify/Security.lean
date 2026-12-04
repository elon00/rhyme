import LeanVerify.Invariants
namespace LeanVerify
theorem rhyme_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rhymeMint st amt val = none := by
  simp [rhymeMint, hLock]

theorem rhyme_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rhymeUnitCostWei) : rhymeMint st amt val = none := by
  unfold rhymeMint
  simp [Nat.not_le_of_lt hUnder]

theorem rhyme_zero_owner_rejected (st : ContractState) :
    rhymeAcceptOwner st 0 = none := by
  simp [rhymeAcceptOwner]
end LeanVerify
