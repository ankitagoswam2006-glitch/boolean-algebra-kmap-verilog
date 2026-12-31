## Q1
`F = AB + A'B + AB'`

`= B(A + A') + AB'` (distributive)

`= B + AB'` (complement)

`= A + B` (absorption: X + X'Y = X + Y)

**Minimum:** `F = A + B`

## Q2
`F = AB + AC + A'B + BC`

`= B(A + A') + AC + BC`

`= B + AC + BC`

`= B + AC` (absorption: B + BC = B)

**Minimum:** `F = B + AC`

## Q3
`F = (A + B)(A + B')(A' + C)`

`(A+B)(A+B') = A + BB' = A`

`F = A(A' + C) = AA' + AC = AC`

**Minimum:** `F = AC`

## Q4
`F = A'B + AB + AB' + A'B'`

`= B(A'+A) + B'(A+A')`

`= B + B' = 1`

**Minimum:** `F = 1`

## Q5
`F = (A+B+C)(A+B'+C)(A'+B+C)`

First two factors: `(A+C+B)(A+C+B') = A+C`

Then `F = (A+C)(A'+B+C)`

Expand and combine: `F = C + A(A' + B) = C + AB`

**Minimum:** `F = C + AB`

## Q6
`F = AB + AC + BC + ABC'`

`AB + ABC' = AB` (absorption: X + XY = X)

`F = AB + AC + BC`

**Minimum:** `F = AB + AC + BC`

## Q7
`F = (A+B)(A'+C)(B'+C)`

`(A'+C)(B'+C) = A'B' + C`

`F = (A+B)(A'B'+C)`

`= (A+B)C + (A+B)A'B'`

`= AC + BC + 0`

**Minimum:** `F = C(A+B) = AC + BC`

## Q8
`F = A'B'C + A'BC + AB'C + ABC`

`= C(A'B' + A'B + AB' + AB)`

`= C[(A'+A)(B'+B)]`

`= C`

**Minimum:** `F = C`

## Q9
`F = (A+B+C')(A+B'+C')(A'+B+C')`

First two factors: `(A+C'+B)(A+C'+B') = A+C'`

`F = (A+C')(A'+B+C')`

Expand and combine: `F = C' + A(A' + B) = C' + AB`

**Minimum:** `F = C' + AB`

## Q10
`F = A'B + AB' + AB + A'B'C`

`AB' + AB = A`

`F = A + A'B + A'B'C`

`= A + A'(B + B'C)`

`= A + A'(B+C)` (B + B'C = B+C)

`= A + B + C` (absorption: X + X'Y = X+Y)

**Minimum:** `F = A + B + C`

