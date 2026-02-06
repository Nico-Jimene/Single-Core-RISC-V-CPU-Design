module core (
    input logic clk,
    input logic rst_n
);

wire ALUSrc;
wire [2:0] ALUCtrl;
wire [31:0] ALUResult;
wire [31:0] pc;
wire [31:0] pcNext;
wire [31:0] pcPlus4;
wire pcSrc;
wire [31:0] pcTarget;
wire [31:0] immExt;
wire [31:0] instruction;
wire [31:0] sourceA;
wire [31:0] writeData;
wire [31:0] sourceB;
wire [31:0] readData;
wire [31:0] resultData;
wire resultSrc;
wire memWrite;
wire regWrite;
wire zero;

assign pcPlus4 = pc + 4;
assign pcNext = pcSrc ? pcTarget : pcPlus4;
assign pcTarget = pc + immExt;

pc pc_inst (
    .clk(clk), 
    .rst_n(rst_n), 
    .pc_next(pcNext), 
    .pc_curr(pc)
); 

instructionMemory instrMem_inst (
    .address(pc),
    .instruction(instruction)
);

registerFile regFile_inst(
    .clk(clk),
    .rst_n(rst_n),
    .address_rs1(instruction[19:15]),
    .address_rs2(instruction[24:20]),
    .address_rs3(instruction[11:7]), 
    .write_data(resultData),    
    .write_enable(regWrite),   
    .read_data_rs1(sourceA),      
    .read_data_rs2(writeData)    
);

signExtend signExtend_inst (
    .imm_input(instruction[31:7]),
    .imm_exit(immExt)
);

assign sourceB = ALUSrc ? immExt : writeData;

alu ALU__inst (
    .src_a(sourceA),
    .src_b(sourceB),
    .alu_control(ALUCtrl),
    .alu_result(ALUResult),
    .zero(zero)
);

assign resultData = resultSrc ? readData : ALUResult;

dataMemory dataMem_inst (
    .clk(clk),
    .rst_n(rst_n),
    .address(ALUResult),
    .write_data(writeData),
    .write_enable(memWrite),
    .read_data(readData)
);

controlUnit ctrlUnit_inst (
    .op(instruction[6:0]), 
    .funct3(instruction[14:12]), 
    .funct7_5(instruction[30]), 
    .zero(zero), 
    .PCSrc(pcSrc), 
    .ResultSrc(), 
    .MemWrite(memWrite), 
    .ALUControl(ALUCtrl), 
    .ALUSrc(), 
    .ImmSrc(), 
    .RegWrite(regWrite)
)



endmodule