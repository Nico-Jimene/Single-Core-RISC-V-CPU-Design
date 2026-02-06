module dataMemory (
    input logic clk,
    input logic rst_n,
    input logic [31:0] address,
    input logic [31:0] write_data,
    input logic write_enable,
    output logic [31:0] read_data
);

logic [31:0] memory_array [0:255];

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin 
        read_data <= 32'b0;
    end else if (write_enable) begin
        memory_array[address[31:0]] <= write_data;
    end else if (!write_enable) begin
        read_data <= memory_array[address[31:0]];
    end 
end

endmodule