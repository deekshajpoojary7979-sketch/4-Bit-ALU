
module tb_alu4;

    reg [3:0] a, b;
    reg [2:0] op;

    wire [3:0] result;
    wire carry, zero;

    integer pass_count;
    integer fail_count;

    alu4 uut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .carry(carry),
        .zero(zero)
    );

    task check;
        input [3:0] test_a;
        input [3:0] test_b;
        input [2:0] test_op;
        input [3:0] expected_result;
        input expected_carry;
        input expected_zero;

        begin
            a = test_a;
            b = test_b;
            op = test_op;

            #10;

            if ((result === expected_result) &&
                (carry === expected_carry) &&
                (zero === expected_zero)) begin

                $display("PASS: A=%h B=%h OP=%b RESULT=%h CARRY=%b ZERO=%b",
                    a, b, op, result, carry, zero);

                pass_count = pass_count + 1;
            end
            else begin

                $display("FAIL: A=%h B=%h OP=%b RESULT=%h EXPECTED=%h CARRY=%b ZERO=%b",
                    a, b, op, result, expected_result, carry, zero);

                fail_count = fail_count + 1;
            end
        end
    endtask

    initial begin

        pass_count = 0;
        fail_count = 0;

        $display("--------------------------------");
        $display("       4-BIT ALU TESTING");
        $display("--------------------------------");

        // Addition
        check(4'd5, 4'd3, 3'b000, 4'd8, 1'b0, 1'b0);

        // Addition overflow: 9 + 8 = 17
        check(4'd9, 4'd8, 3'b000, 4'd1, 1'b1, 1'b0);

        // Subtraction: 5 - 3 = 2
        check(4'd5, 4'd3, 3'b001, 4'd2, 1'b1, 1'b0);

        // Negative subtraction: 3 - 5 = -2
        check(4'd3, 4'd5, 3'b001, 4'b1110, 1'b0, 1'b0);

        // AND
        check(4'b1100, 4'b1010, 3'b010, 4'b1000, 1'b0, 1'b0);

        // OR
        check(4'b1100, 4'b1010, 3'b011, 4'b1110, 1'b0, 1'b0);

        // XOR
        check(4'b1100, 4'b1010, 3'b100, 4'b0110, 1'b0, 1'b0);

        // NOT A
        check(4'b0101, 4'b0000, 3'b101, 4'b1010, 1'b0, 1'b0);

        // Zero result using subtraction
        check(4'd5, 4'd5, 3'b001, 4'd0, 1'b1, 1'b1);

        // Zero result using AND
        check(4'b0000, 4'b1111, 3'b010, 4'd0, 1'b0, 1'b1);

        // Default operation
        check(4'd5, 4'd3, 3'b110, 4'd0, 1'b0, 1'b1);

        $display("--------------------------------");
        $display("TOTAL PASSED: %0d", pass_count);
        $display("TOTAL FAILED: %0d", fail_count);
        $display("--------------------------------");

        if (fail_count == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("SOME TESTS FAILED!");

        $finish;
    end

endmodule

