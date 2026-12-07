import LeanVerify.Invariants
namespace LeanVerify
theorem electrolocation_field_read_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : electrolocation_field_readMint st amt val = none := by
  simp [electrolocation_field_readMint, hLock]

theorem electrolocation_field_read_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * electrolocation_field_readUnitCostWei) : electrolocation_field_readMint st amt val = none := by
  unfold electrolocation_field_readMint
  simp [Nat.not_le_of_lt hUnder]

theorem electrolocation_field_read_zero_owner_rejected (st : ContractState) :
    electrolocation_field_readAcceptOwner st 0 = none := by
  simp [electrolocation_field_readAcceptOwner]
end LeanVerify
