import LeanVerify.Correctness
namespace LeanVerify
def heinrich_hertz_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (heinrich_hertz_aiDisburse heinrich_hertz_aiInitReserve 7 200).isSome = true := by decide
example : heinrich_hertz_aiDisburse heinrich_hertz_aiInitReserve 9 200 = none := by decide
example : heinrich_hertz_aiDisburse heinrich_hertz_aiInitReserve 7 600 = none := by decide
end LeanVerify
