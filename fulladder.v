module fulladder(
    input x,
    input y,
    input cin,
    output reg cout,
    output reg sum
);
always @*
    begin
        {cout, sum} = x + y + cin;
end
endmodule

