import Std

-- lean-ir-tool uses this notation for natural numbers.
notation "ℕ" => Nat

namespace Hopswitch

-- Squares are numbered 0 to 6. The vector omits the gap and lists the pawns
-- from left to right. W means white. B means black.
abbrev Board := Fin 7 × Vector Bool 6
abbrev W := false
abbrev B := true

def start : Board := (3, #v[W, W, W, B, B, B])
def goal : Board := (3, #v[B, B, B, W, W, W])

-- Move the pawn at i into the gap. A step preserves the order of the pawns.
-- A jump exchanges two adjacent pawns in the vector. Both directions are legal.
def move (s : Board) (i : Fin 7) : Option Board :=
  let l := min s.1.val i.val
  let r := max s.1.val i.val
  if r = l + 1 then some (i, s.2)
  else if h : r = l + 2 then
    some (i, s.2.swap l (l + 1) (by omega) (by omega))
  else none

-- Count the pairs in which a black pawn is to the left of a white pawn.
def pairs : List Bool → Nat
  | [] => 0
  | x :: xs => (if x then xs.count W else 0) + pairs xs

-- With an even gap index, a jump can swap entries 0 and 1, 2 and 3, or 4 and 5.
-- With an odd index, it can only swap 1 and 2 or 3 and 4. These swaps preserve
-- the value below. A step changes the parity and changes the value by one.
def stepScore (s : Board) : Nat :=
  let p := s.2
  if s.1.val % 2 = 0 then 1 + 2 * (p[0].toNat + p[1].toNat)
  else if p[0] = p[1] ∧ p[1] = p[2] then 6 * p[0].toNat
  else 2 + 2 * p[0].toNat

def score (s : Board) : Nat := pairs s.2.toList + stepScore s

theorem move_bound (s : Board) (i : Fin 7) :
    ∀ t ∈ move s i, score t ≤ score s + 1 := by
  -- The kernel checks all gap positions, source squares and pawn colors.
  have check : ∀ (g j : Fin 7) (a b c d e f : Bool),
      let u : Board := (g, #v[a, b, c, d, e, f])
      ∀ t ∈ move u j, score t ≤ score u + 1 := by decide +kernel
  obtain ⟨g, p⟩ := s
  have hp : p = #v[p[0], p[1], p[2], p[3], p[4], p[5]] :=
    (Vector.ofFn_getElem (xs := p)).symm
  rw [hp]
  exact check g i _ _ _ _ _ _

theorem path_bound (xs : List (Fin 7)) (s t : Board) (h : xs.foldlM move s = some t) :
    score t ≤ score s + xs.length := by
  induction xs generalizing s with
  | nil =>
    have : s = t := Option.some.inj h
    simp [this]
  | cons i xs ih =>
    obtain ⟨u, hu, ht⟩ := Option.bind_eq_some_iff.mp h
    have hmove := move_bound s i u hu
    have hrest := ih u ht
    simp only [List.length_cons]
    omega

-- Each entry is the square from which a pawn moves. An illegal move gives none.
def IsSolutionLength (n : Nat) : Prop :=
  ∃ xs : List (Fin 7), xs.length = n ∧ xs.foldlM move start = some goal

theorem minimum : IsSolutionLength 15 ∧ ∀ n : Nat, IsSolutionLength n → 15 ≤ n := by
  constructor
  · exact ⟨[2, 4, 5, 3, 1, 0, 2, 4, 6, 5, 3, 1, 2, 4, 3], rfl, by decide⟩
  · rintro n ⟨xs, rfl, h⟩
    have hb := path_bound xs start goal h
    change 15 ≤ 0 + xs.length at hb
    simpa using hb

end Hopswitch
