
module alu4 (
    input  [3:0] a,
    input  [3:0] b,
    input  [2:0] op,
    output reg [3:0] result,
    output reg carry,
    output zero
);

    reg [4:0] temp;

    always @(*) begin

        result = 4'd0;
        carry  = 1'b0;
        temp   = 5'd0;

        case (op)

            // Addition
            3'b000: begin
                temp = {1'b0, a} + {1'b0, b};
                result = temp[3:0];
                carry = temp[4];
            end

            // Subtraction using two's complement
            3'b001: begin
                temp = {1'b0, a} + {1'b0, ~b} + 5'd1;
                result = temp[3:0];
                carry = temp[4];
            end

            // AND
            3'b010: begin
                result = a & b;
            end

            // OR
            3'b011: begin
                result = a | b;
            end

            // XOR
            3'b100: begin
                result = a ^ b;
            end

            // NOT A
            3'b101: begin
                result = ~a;
            end

            // Default case
            default: begin
                result = 4'd0;
                carry = 1'b0;
            end

        endcase
    end

    assign zero = (result == 4'd0);

endmodule
