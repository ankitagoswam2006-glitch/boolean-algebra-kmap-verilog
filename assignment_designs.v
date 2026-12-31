// Part A: Boolean algebra expressions transcribed from the assignment.
module boolean_algebra_3var(
    input wire A, B, C,
    output wire F1, F2, F3, F4, F5,
    output wire F6, F7, F8, F9, F10
);
    assign F1  = (A & B) | (~A & B) | (A & ~B);
    assign F2  = (A & B) | (A & C) | (~A & B) | (B & C);
    assign F3  = (A | B) & (A | ~B) & (~A | C);
    assign F4  = (~A & B) | (A & B) | (A & ~B) | (~A & ~B);
    assign F5  = (A | B | C) & (A | ~B | C) & (~A | B | C);
    assign F6  = (A & B) | (A & C) | (B & C) | (A & B & ~C);
    assign F7  = (A | B) & (~A | C) & (~B | C);
    assign F8  = (~A & ~B & C) | (~A & B & C) | (A & ~B & C) | (A & B & C);
    assign F9  = (A | B | ~C) & (A | ~B | ~C) & (~A | B | ~C);
    assign F10 = (~A & B) | (A & ~B) | (A & B) | (~A & ~B & C);
endmodule

// Part B, Section 1: 2-variable K-map functions.
module kmap_2var(
    input wire A, B,
    output wire F11, F12, F13, F14
);
    // Q11: Sigma m(0,2,3) -> A + B'
    assign F11 = A | ~B;

    // Q12: Pi M(1,2) -> (A + B')(A' + B)
    assign F12 = (A | ~B) & (~A | B);

    // Q13: Sigma m(0,1,2,3) -> 1
    assign F13 = 1'b1;

    // Q14: Sigma m(1,3), d(0) -> B
    assign F14 = B;
endmodule

// Part B, Section 2: 3-variable K-map functions.
module kmap_3var(
    input wire A, B, C,
    output wire F15, F16, F17, F18, F19, F20
);
    // Q15: Sigma m(0,2,3,6,7) -> B + A'C'
    assign F15 = B | (~A & ~C);

    // Q16: Pi M(0,2,4,6) -> C
    assign F16 = C;

    // Q17: Sigma m(1,3,5,7) -> C
    assign F17 = C;

    // Q18: Sigma m(0,1,2,5,6,7) -> AC + BC' + A'B'
    assign F18 = (A & C) | (B & ~C) | (~A & ~B);

    // Q19: Sigma m(1,2,3,5,7) + d(0,4) -> A' + C
    assign F19 = ~A | C;

    // Q20: Pi M(1,3,5,7) + d(0,2) -> C'
    assign F20 = ~C;
endmodule
