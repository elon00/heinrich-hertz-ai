import LeanVerify.Transitions
namespace LeanVerify
def heinrich_hertz_aiCurvePrice (supply : Nat) : Nat :=
  heinrich_hertz_aiInitialPrice + heinrich_hertz_aiSlope * supply
end LeanVerify
