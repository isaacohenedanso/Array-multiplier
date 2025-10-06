module pp(bit_of_pp, m, q, cin, sum, cout, q_next, m_next);
input bit_of_pp, m, q, cin;
output cout, sum, q_next, m_next;

wire a;

and and1(a, m, q);
fulladder add (.x(a), .y(bit_of_pp), .cin(cin), .sum(sum), .cout(cout));
assign q_next = q;
assign m_next = m;
endmodule
