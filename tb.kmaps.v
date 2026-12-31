module tb_kmap_2var;
    reg A,B;
    wire F11,F12,F13,F14;
    integer i, errors;
    reg e11,e12,e13,e14;
    kmap_2var dut(.*);
    initial begin
        $dumpfile("kmap_2var_waveform.vcd");
        $dumpvars(0,tb_kmap_2var);
        errors=0;
        $display("PART B: 2-VARIABLE K-MAP VERIFICATION");
        $display("A B | F11 F12 F13 F14 | STATUS");
        for(i=0;i<4;i=i+1) begin
            {A,B}=i[1:0]; #10;
            e11=A|~B; e12=(A|~B)&(~A|B); e13=1'b1; e14=B;
            if ({F11,F12,F13,F14} !== {e11,e12,e13,e14}) begin
                errors=errors+1; $display("%b %b | mismatch | FAIL",A,B);
            end else $display("%b %b |  %b   %b   %b   %b | PASS",A,B,F11,F12,F13,F14);
        end
        if(errors==0) $display("RESULT: PASS - all 2-variable outputs verified.");
        else $display("RESULT: FAIL - %0d mismatches.",errors);
        $finish;
    end
endmodule

module tb_kmap_3var;
    reg A,B,C;
    wire F15,F16,F17,F18,F19,F20;
    integer i, errors;
    reg e15,e16,e17,e18,e19,e20;
    kmap_3var dut(.*);
    initial begin
        $dumpfile("kmap_3var_waveform.vcd");
        $dumpvars(0,tb_kmap_3var);
        errors=0;
        $display("PART B: 3-VARIABLE K-MAP VERIFICATION");
        $display("A B C | F15 F16 F17 F18 F19 F20 | STATUS");
        for(i=0;i<8;i=i+1) begin
            {A,B,C}=i[2:0]; #10;
            e15=B|(~A&~C);
            e16=C;
            e17=C;
            e18=(A&C)|(B&~C)|(~A&~B);
            e19=~A|C;
            e20=~C;
            // Q19 has don't-cares at 0,4; Q20 has don't-cares at 0,2.
            if (({F15,F16,F17,F18} !== {e15,e16,e17,e18}) ||
                ((i!=0 && i!=4) && F19 !== e19) ||
                ((i!=0 && i!=2) && F20 !== e20)) begin
                errors=errors+1; $display("%b %b %b | mismatch | FAIL",A,B,C);
            end else $display("%b %b %b |  %b   %b   %b   %b   %b   %b | PASS/ don't-care ignored",
                              A,B,C,F15,F16,F17,F18,F19,F20);
        end
        if(errors==0) $display("RESULT: PASS - all defined 3-variable outputs verified.");
        else $display("RESULT: FAIL - %0d mismatches.",errors);
        $finish;
    end
endmodule
