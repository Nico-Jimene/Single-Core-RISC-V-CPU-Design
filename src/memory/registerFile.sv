module registerFile (
    input logic clk,
    input logic rst_n,
    input logic [4:0] address_rs1,
    input logic [4:0] address_rs2,
    input logic [4:0] address_rs3,
    input logic [31:0] write_data,
    input logic write_enable,
    output logic [31:0] read_data_rs1,
    output logic [31:0] read_data_rs2,
);

    logic [31:0] registers_array [0:31];

    always_ff @ (posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            integer i;
            for (i = 0; i < 32; i = i + 1) begin
                registers_array[i] <= 32'b0;
            end
        end else if (write_enable) begin
            registers_array[address_rs3] <= write_data;
        end
        else begin
            read_data_rs1 <= registers_array[address_rs1];
            read_data_rs2 <= registers_array[address_rs2];
        end
    end


endmodule

