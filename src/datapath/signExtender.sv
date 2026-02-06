module signExtender (
    input logic [31:0] imm_input,
    input logic [1:0] imm_src,
    output logic [31:0] imm_ext
);

    always_comb begin
            case (imm_src)
                2'b00: imm_ext = {{20{imm_input[31]}}, imm_input[31:20]}; // I-type
                2'b01: imm_ext = {{20{imm_input[31]}}, imm_input[31:25], imm_input[11:7]}; // S-Type
                2'b10: imm_ext = {{19{imm_input[31]}}, imm_input[31], imm_input[7], imm_input[30:25], imm_input[11:8], 1'b0}; // B-Type
                2'b11: imm_ext = {{11{imm_input[31]}}, imm_input[31], imm_input[19:12], imm_input[20], imm_input[30:21], 1'b0}; // J-Type
                default: imm_ext = 32'b0;
            endcase

        end

endmodule