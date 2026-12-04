import LeanVerify.Invariants
namespace LeanVerify
theorem sensorx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sensorxMint st amt val = none := by
  simp [sensorxMint, hLock]

theorem sensorx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sensorxUnitCostWei) : sensorxMint st amt val = none := by
  unfold sensorxMint
  simp [Nat.not_le_of_lt hUnder]

theorem sensorx_zero_owner_rejected (st : ContractState) :
    sensorxAcceptOwner st 0 = none := by
  simp [sensorxAcceptOwner]
end LeanVerify
