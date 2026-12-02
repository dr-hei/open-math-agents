import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.Field.Defs

/-!
# A square matrix over a field is similar to its transpose

Let $A$ be an $n \times n$ matrix with entries in a field $F$, and write $A^{\top}$ for its
transpose. The claim is that $A$ and $A^{\top}$ are similar: there is an invertible matrix $P$
with $A^{\top} = P^{-1} A P$. We record that without inverses as $P A^{\top} = A P$: an
invertible matrix is precisely a unit of the matrix algebra, and multiplying the displayed
equation by $P$ on the left turns it into $P A^{\top} = A P$, so the two readings are the same.

The MathOverflow thread asks for a proof of this fact that stays clear of the structure theory
of modules over a principal ideal domain (elementary divisors, invariant factors, Smith normal
form, Jordan normal form).

Source: https://mathoverflow.net/questions/122345
Credit: @dr-hei
-/

namespace OMA.S_mo_122345

theorem main : ∀ (n : ℕ) (F : Type _) [Field F] (A : Matrix (Fin n) (Fin n) F),
    ∃ P : Matrix (Fin n) (Fin n) F, IsUnit P ∧ P * A.transpose = A * P := by sorry

end OMA.S_mo_122345
