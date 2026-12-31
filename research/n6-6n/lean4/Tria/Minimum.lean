import Tria.Face
namespace Tria
-- Word 1 in little-endian ternary. Encoded digits 1,0 mean balanced 0,-1.
def target (x y : T) : T := if x.val = 0 ∧ y.val = 0 then 1 else 0
def pairRun (u : Cell 2) (v : Cell 3) (x y : T) : T :=
  let r := feed u fun j => if j.val = 0 then x else y
  feed v fun j => if j.val = 0 then x else if j.val = 1 then y else r
theorem misses : ∀ (k : Fin 81) (a b : Fin 2) (l : Fin 81) (c d : Fin 3),
    ¬ ∀ x y : T, pairRun ⟨k,a,b⟩ ⟨l,c,d⟩ x y = target x y := by native_decide
theorem two_insufficient (u : Cell 2) (v : Cell 3) :
    ¬ (∀ x y, pairRun u v x y = target x y) := by
  intro h
  exact misses u.k u.a u.b v.k v.a v.b h
theorem one_insufficient : ∀ (k : Fin 81) (a b : Fin 2),
    ¬ ∀ x y : T, (feed ⟨k,a,b⟩ fun j => if j.val = 0 then x else y) = target x y := by native_decide
#print axioms one_insufficient
#print axioms two_insufficient
end Tria
