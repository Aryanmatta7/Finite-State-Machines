module serial_adder (
    input  a,
    input  b,
    input  clk,
    input  reset,
    output reg sum
);

    reg carry;
    reg sum_next;
    reg carry_next;

    // Combinational calculation
    always @(*) begin
        sum_next   = a ^ b ^ carry;
        carry_next = (a & b) | (a & carry) | (b & carry);
    end

    // Store both results at the clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            carry <= 1'b0;
            sum   <= 1'b0;
        end
        else begin
            carry <= carry_next;
            sum   <= sum_next;
        end
    end

endmodule