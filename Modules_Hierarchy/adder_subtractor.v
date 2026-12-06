module top_module (
    input  [31:0] a,
    input  [31:0] b,
    input         sub,
    output [31:0] sum
);

    wire [31:0] bx;
    wire cout1;

    // XOR operation to invert b when sub = 1
    assign bx = b ^ {32{sub}};

    // Lower 16-bit adder
    add16 add1 (
        .a(a[15:0]),
        .b(bx[15:0]),
        .cin(sub),
        .sum(sum[15:0]),
        .cout(cout1)
    );

    // Upper 16-bit adder
    add16 add2 (
        .a(a[31:16]),
        .b(bx[31:16]),
        .cin(cout1),
        .sum(sum[31:16]),
        .cout()
    );

endmodule
