import LeanVerify.Correctness
namespace LeanVerify
def mario_molina_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (mario_molina_aiDisburse mario_molina_aiInitReserve 7 200).isSome = true := by decide
example : mario_molina_aiDisburse mario_molina_aiInitReserve 9 200 = none := by decide
example : mario_molina_aiDisburse mario_molina_aiInitReserve 7 600 = none := by decide
end LeanVerify
