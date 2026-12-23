# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Shannon’s binary knight spiral include every nonnegative integer?

## Original statement

    Start at the origin of the integer lattice and take unit steps right, up, left and down in repeated cycles. The successive runs have lengths $1,1,2,2,3,3,\ldots$. Call two cells a knight’s move apart if their absolute coordinate differences are $(1,2)$ or $(2,1)$.
    
    Write $a(0)=0$ as a single zero at the origin. At each later step choose the least unused positive integer whose ordinary binary expansion can be appended along the spiral, one bit per cell, most significant bit first. To test a candidate, also put a temporary $1$ in the cell immediately after its last bit. Among all the ones in the earlier terms, the candidate and this extra cell, no two may be a knight’s move apart. The temporary cell is the first cell of the next term.
    
    Does there exist an infinite sequence following this rule in which every nonnegative integer occurs? In symbols, must every integer $v\ge 0$ occur as $a(n)$ for some $n\ge 0$?

## Source or original work

    Scott R. Shannon recorded the conjecture in revision eight of OEIS A396603 on June 2, 2026. Open Math Agents gives a conditional reduction to binary words consisting entirely of ones.

## Definitions and assumptions

    Indices start at $0$. Cells are numbered from $1$ in order of traversal. Each term contributes exactly its own bits, with no separators.
