import LeanVerify.Transitions
namespace LeanVerify
def mario_molina_aiCurvePrice (supply : Nat) : Nat :=
  mario_molina_aiInitialPrice + mario_molina_aiSlope * supply
end LeanVerify
