`timescale 1ns / 1ps
module arr_mul_tb;

reg m3, m2, m1, m0;
reg q3, q2, q1, q0;

wire p7, p6, p5, p4, p3, p2, p1, p0;

array_multiplier uut(.m3(m3),.m2(m2), .m1(m1), .m0(m0), .q3(q3), .q2(q2), .q1(q1), .q0(q0), .p7(p7), .p6(p6), .p5(p5), .p4(p4), .p3(p3), .p2(p2), .p1(p1), .p0(p0));

initial begin
    $dumpfile("arr_mul.vcd");
    $dumpvars(0, arr_mul_tb);
    $monitor("p7=%b, p6=%b p5=%b, p4=%b, p3=%b, p2=%b, p1=%b, p0=%b, m3=%b, m2=%b, m1=%b, m0=%b, q3=%b, q2=%b, q1=%b, q0=%b",p7,  p6, p5, p4, p3, p2, p1, p0, m3, m2, m1, m0, q3, q2, q1, q0);
    end

    integer i =0;
    initial begin
        for(i = 0; i < 256; i = i + 1) begin
        {m3, m2, m1, m0, q3, q2, q1, q0} = i;
        #1;
        end
    end
endmodule
        
