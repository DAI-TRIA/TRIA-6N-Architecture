import Tria.Data
namespace Tria
abbrev T := Fin 3
def val (x : T) : Int := (x.val : Int) - 1
def sign (x : Int) : Int := if x < 0 then -1 else if x = 0 then 0 else 1
def trit (x : Int) : T := if x < 0 then 0 else if x = 0 then 1 else 2
def digit (n p : Nat) : T := ⟨n / p % 3, Nat.mod_lt _ (by decide)⟩
def gate (e d m c x y : T) : T :=
  let a := val x
  let b := val y
  let eq : Int := if a = b then 1 else -1
  let mag : Int := if a = b then 0 else if (a-b).natAbs = 1 then -1 else 1
  trit (val e * eq + val d * sign (a-b) + val m * mag + val c * sign (a+b))
def n6 (k : Fin 81) := gate (digit k.val 27) (digit k.val 9) (digit k.val 3) (digit k.val 1)
def pack (a b c d e f g h i : T) : Nat :=
  a.val + 3*b.val + 9*c.val + 27*d.val + 81*e.val + 243*f.val +
    729*g.val + 2187*h.val + 6561*i.val
def table (f : T → T → T) : Nat :=
  pack (f 0 0) (f 0 1) (f 0 2) (f 1 0) (f 1 1) (f 1 2) (f 2 0) (f 2 1) (f 2 2)
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
theorem coefficients : ∀ e d m c : T, let k : Nat := 27*e.val + 9*d.val + 3*m.val + c.val; k < 81 ∧
    digit k 27 = e ∧ digit k 9 = d ∧ digit k 3 = m ∧ digit k 1 = c := by decide
#print axioms coefficients
theorem agrees : ∀ k : Fin 81, table (n6 k) = published k.val := by decide
theorem recover : ∀ k : Fin 81, inverse (published k.val) = k.val := by decide
theorem distinct (k l : Fin 81) (h : n6 k = n6 l) : k = l := by
  apply Fin.ext
  rw [← recover k, ← recover l, ← agrees k, ← agrees l, h]
theorem cells : ∀ (k : Fin 81) (x y : T), n6 k x y = digit (published k.val) (3^(3*x.val+y.val)) := by decide
#print axioms cells
#print axioms agrees
#print axioms distinct
end Tria
