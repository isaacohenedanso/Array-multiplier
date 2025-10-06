module array_multiplier(m3, m2, m1, m0, q3, q2, q1, q0, p7, p6, p5, p4, p3, p2, p1, p0);
input m3, m2, m1, m0, q3, q2, q1, q0;
output p7, p6, p5, p4, p3, p2, p1, p0;

parameter zero = 1'b0;

//pp(bit_of_pp, m, q, cin, sum, cout, q_next, m_next);
//first row
pp pp0(zero, m0, q0, zero, p0, p0_cout, q_next0, m_next0);
pp pp1(zero, m1, q_next0, p0_cout, p1_sum, p1_cout, q_next1, m_next1);
pp pp2(zero, m2, q_next1, p1_cout, p2_sum, p2_cout, q_next2, m_next2);
pp pp3(zero, m3, q_next2, p2_cout, p3_sum, p3_cout, q_next3, m_next3);

//pp(bit_of_pp, m, q, cin, sum, cout, q_next, m_next);
//second row
pp pp4(p1_sum, m_next0, q1, zero, p1, p4_cout, q_next4, m_next4);
pp pp5(p2_sum, m_next1, q_next4, p4_cout, p5_sum, p5_cout, q_next5, m_next5);
pp pp6(p3_sum, m_next2, q_next5, p5_cout, p6_sum, p6_cout, q_next6, m_next6);
pp pp7(p3_cout, m_next3, q_next6, p6_cout, p7_sum, p7_cout, q_next7, m_next7);

//pp(bit_of_pp, m, q, cin, sum, cout, q_next, m_next);
//third row
pp pp8(p5_sum, m_next4, q2, zero, p2, p8_cout, q_next8, m_next8);
pp pp9(p6_sum, m_next5, q_next8, p8_cout, p9_sum, p9_cout, q_next9, m_next9);
pp pp10(p7_sum, m_next6, q_next9, p9_cout, p10_sum,  p10_cout, q_next10, m_next10);
pp pp11(p7_cout, m_next7, q_next10, p10_cout, p11_sum, p11_cout, q_next_11, m_next11);

//pp(bit_of_pp, m, q, cin, sum, cout, q_next, m_next);
//last row
pp pp12(p9_sum, m_next8, q3, zero, p3, p12_cout, q_next12, m_next12);
pp pp13(p10_sum, m_next9, q_next12, p12_cout, p4, p13_cout, q_next13, m_next13);
pp pp14(p11_sum, m_next10, q_next13, p13_cout, p5, p14_cout, q_next14, m_next14);
pp pp15(p11_cout, m_next11, q_next14, p14_cout, p6, p15_cout, q_next15, m_next15);

assign p7 = p15_cout;

endmodule
