module full_adder ( // 1-bit Full Adder
    input  logic a,
    input  logic b,
    input  logic cin,
    output logic sum,
    output logic cout
);

    logic wire_1, wire_2;

    assign wire_1 = a ^ b;          // bitwise XOR
    assign wire_2 = wire_1 & cin;   // bitwise AND

    wire wire_3 = a & b;            // bitwise AND

    always_comb begin
        sum = wire_1 ^ cin;
        cout = wire_3 | wire_2;
    end

endmodule