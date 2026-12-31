import Tria.Basic
import Tria.Witness
namespace Tria
structure Cell (n : Nat) where
  k : Fin 81
  a : Fin n
  b : Fin n
structure Face where
  u : Cell 2
  v : Cell 3
  w : Cell 4
def byteAt (i : Nat) := (certificate.get ⟨i⟩).toNat - 40
def readCell (p n : Nat) : Cell (n+1) :=
  let b := byteAt (p+1)
  ⟨⟨byteAt p % 81, Nat.mod_lt _ (by decide)⟩,
   ⟨b/4%(n+1), Nat.mod_lt _ (Nat.succ_pos n)⟩,
   ⟨b%4%(n+1), Nat.mod_lt _ (Nat.succ_pos n)⟩⟩
def face (i : Nat) : Face := ⟨readCell (6*i) 1, readCell (6*i+2) 2, readCell (6*i+4) 3⟩
def feed {n : Nat} (g : Cell n) (s : Fin n → T) := n6 g.k (s g.a) (s g.b)
def run (f : Face) (x y : T) : T :=
  let r := feed f.u fun j => if j.val = 0 then x else y
  let s := feed f.v fun j => if j.val = 0 then x else if j.val = 1 then y else r
  feed f.w fun j => if j.val = 0 then x else if j.val = 1 then y else if j.val = 2 then r else s
def row (a b c d e f g h i x y : T) : T :=
  if x.val = 0 then (if y.val = 0 then a else if y.val = 1 then b else c)
  else if x.val = 1 then (if y.val = 0 then d else if y.val = 1 then e else f)
  else (if y.val = 0 then g else if y.val = 1 then h else i)
theorem replay : ∀ (a b c d e f g h i x y : T),
    run (face (pack a b c d e f g h i)) x y = row a b c d e f g h i x y := by native_decide
theorem casesT : ∀ x : T, x = 0 ∨ x = 1 ∨ x = 2 := by decide
theorem complete (f : T → T → T) : ∃ g : Face, ∀ x y, run g x y = f x y := by
  refine ⟨face (table f), ?_⟩
  intro x y
  unfold table
  rw [replay]
  have hx : x = 0 ∨ x = 1 ∨ x = 2 := casesT x
  have hy : y = 0 ∨ y = 1 ∨ y = 2 := casesT y
  rcases hx with hx|hx|hx <;> rcases hy with hy|hy|hy <;> subst x <;> subst y <;> rfl
#print axioms complete
end Tria
