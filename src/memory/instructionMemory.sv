module instructionMemory(
    input logic [31:0] address,
    output logic [31:0] instruction
);

    logic [31:0] instructions_array [0:8191];

    assign instruction = instructions_array[address[13:2]];



endmodule 