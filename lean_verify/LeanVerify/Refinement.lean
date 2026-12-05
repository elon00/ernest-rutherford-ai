import LeanVerify.Correctness
namespace LeanVerify
def ernest_rutherford_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (ernest_rutherford_aiDisburse ernest_rutherford_aiInitReserve 7 200).isSome = true := by decide
example : ernest_rutherford_aiDisburse ernest_rutherford_aiInitReserve 9 200 = none := by decide
example : ernest_rutherford_aiDisburse ernest_rutherford_aiInitReserve 7 600 = none := by decide
end LeanVerify
