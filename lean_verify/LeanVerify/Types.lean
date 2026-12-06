-- Grounded in electrolocation-field-read (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def electrolocation_field_readUnitCostWei : Nat := 100000
def electrolocation_field_readMaxCap : Nat := 10000
def electrolocation_field_readDecimals : Nat := 18
inductive ElectrolocationFieldReadErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
