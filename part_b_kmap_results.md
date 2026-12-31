# Part B — Karnaugh Map Results

Minterm numbering uses binary order `ABC` (or `AB` for two variables), with the
leftmost variable as the most significant bit. A prime denotes complement.

## Section 1 — Two-variable K-maps

The 2-variable Gray-code column order is `B = 0, 1` and row order is `A = 0, 1`.

| Problem | Given function | K-map values in AB order | Minimum result |
|---|---|---|---|
| 11 | Σm(0,2,3) | 1,0,1,1 | SOP: `A + B'` |
| 12 | ΠM(1,2) | 1,0,0,1 | POS: `(A + B')(A' + B)` |
| 13 | Σm(0,1,2,3) | 1,1,1,1 | `1` |
| 14 | Σm(1,3) + d(0) |  X,1,0,1 | SOP: `B` |

For Problem 14, `X` is the don't-care cell at minterm 0. The minimum result
`B` covers the two required 1-cells; the don't-care is not needed.

## Section 2 — Three-variable K-maps

Use Gray-code columns `BC = 00, 01, 11, 10`; rows are `A = 0, 1`.

| Problem | Given function | Minimum result |
|---|---|---|
| 15 | Σm(0,2,3,6,7) | SOP: `B + A'C'` |
| 16 | ΠM(0,2,4,6) | POS: `C` |
| 17 | Σm(1,3,5,7) | SOP: `C` |
| 18 | Σm(0,1,2,5,6,7) | SOP: `AC + BC' + A'B'` |
| 19 | Σm(1,2,3,5,7) + d(0,4) | SOP: `A' + C` |
| 20 | ΠM(1,3,5,7) + d(0,2) | POS: `C'` |

## Cell layouts (Gray-code order)

### 2-variable map

| A \\ B | 0 | 1 |
|---|---:|---:|
| 0 | m0 | m1 |
| 1 | m2 | m3 |

### 3-variable map

| A \\ BC | 00 | 01 | 11 | 10 |
|---|---:|---:|---:|---:|
| 0 | m0 | m1 | m3 | m2 |
| 1 | m4 | m5 | m7 | m6 |
