import LeanVerify.Correctness
namespace LeanVerify
def electrolocation_field_readInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (electrolocation_field_readMint electrolocation_field_readInit 2 (2 * electrolocation_field_readUnitCostWei)).isSome = true := by decide
example : electrolocation_field_readMint { electrolocation_field_readInit with locked := 2 } 1 electrolocation_field_readUnitCostWei = none := by decide
example : electrolocation_field_readAcceptOwner electrolocation_field_readInit 0 = none := by decide
end LeanVerify
