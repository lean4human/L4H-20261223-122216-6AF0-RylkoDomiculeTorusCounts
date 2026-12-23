import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.SetTheory.Cardinal.Finite

def rylkoStep (w j : ℕ) (d : Fin 4) : ℕ :=
  if d.val = 0 then (j + 1) % w
  else if d.val = 1 then (j + w - 1) % w
  else if d.val = 2 then j
  else (j + 1) % w

def rylkoIncident {w : ℕ} (e : Fin w × Fin w × Fin 4) (i j : Fin w) : Prop :=
  let r := e.1.val
  let c := e.2.1.val
  let d := e.2.2
  (i.val = r ∧ j.val = c) ∨
    (i.val = (if d.val = 0 then r else (r + 1) % w) ∧ j.val = rylkoStep w c d)

def rylkoTiling (w : ℕ) (E : Finset (Fin w × Fin w × Fin 4)) : Prop :=
  ∀ i j : Fin w, ∃! e, e ∈ E ∧ rylkoIncident e i j

noncomputable def rylkoTorus (n : ℕ) : ℕ :=
  Nat.card {E : Finset (Fin (2 * n) × Fin (2 * n) × Fin 4) // rylkoTiling (2 * n) E}

def rylkoData : List ℕ :=
  [1, 24, 17552, 1393836408, 10460530355843328, 7259829482503772231361024,
   464778919849879305868191391185324176,
   2743949253453878323721620757393919402021091285528,
   1493818604384654177402428232647033968399591852459255168583663616]

def wishpool_target_prop : Prop :=
  (∀ n : Fin 9, rylkoTorus n.val = rylkoData.getD n.val 0) ∧
  (let estimate : ℝ := 5655119110413253 / 10 ^ 16
   let gap := Real.log ((rylkoTorus 8 : ℝ) / 2) / 256 - estimate
   445 / 10 ^ 12 < gap ∧ gap < 455 / 10 ^ 12)
