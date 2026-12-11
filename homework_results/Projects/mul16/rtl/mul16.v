module mul16 (
    input  wire        clk,
    input  wire [15:0] a,
    input  wire [15:0] b,
    output reg  [31:0] product
);
    reg [15:0] a_q, b_q;

    always @(posedge clk) begin
        a_q     <= a;
        b_q     <= b;
        product <= a_q * b_q;
    end
endmodule
