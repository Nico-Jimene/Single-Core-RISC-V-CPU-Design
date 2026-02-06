module alu (
    input logic [31:0] src_a,
    input logic [31:0] src_b,
    input logic [2:0] alu_control,
    output logic [31:0] alu_result,
    output logic zero
);

    always_comb begin
        case (alu_control)
            3'b000: alu_result = src_a + src_b;
            3'b001: alu_result = src_a - src_b;
            3'b010: alu_result = src_a & src_b;
            3'b011: alu_result = src_a | src_b;
            3'b100: alu_result = src_a ^ src_b;
            3'b101: alu_result = src_a << src_b[4:0];
            3'b110: alu_result = src_a >> src_b[4:0];
            // 3'b111: alu_result = $signed(src_a) >>> src_b[4
            default: alu_result = 32'b0;
        endcase

        if (alu_result == 32'b0) begin
            zero = 1'b1;
        end else begin
            zero = 1'b0;
        end
    end

endmodule
