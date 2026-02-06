module controlUnit (
    input logic [6:0] op,
    input logic [2:0] funct3,
    input logic funct7_5,
    input logic zero,
    output logic PCSrc,
    output logic [1:0] ResultSrc,
    output logic MemWrite,
    output logic [1:0] ALUControl,
    output logic ALUSrc,
    output logic [1:0] ImmSrc,
    output logic RegWrite,
);


logic Branch;
logic [1:0] AluOp;
logic Jump;

always_comb begin

    case (op)
        7'b0000011: begin // Load Word
            MemWrite = 0;
            RegWrite = 1;
            ALUSrc = 1;
            ImmSrc = 2'b00;
            ResultSrc = 2'b01;
            Branch = 0;
            AluOp = 2'b00;
            Jump = 0;
        end
        7'b0100011: begin // Store Word
            MemWrite = 1; 
            RegWrite = 0; 
            ALUSrc = 1; 
            ImmSrc = 2'b01; 
            ResultSrc = 2'bxx;
            Branch = 0;
            AluOp = 2'b00;
            Jump = 0;
        end
        7'b0110011: begin // R-Type
            MemWrite = 0; 
            RegWrite = 1; 
            ALUSrc = 0; 
            ImmSrc = 2'bxx; 
            ResultSrc = 2'b00;
            Branch = 0;
            AluOp = 2'b10;
            Jump = 0;
        end
        7'b1100011: begin // Branch-EQ
            MemWrite = 0; 
            RegWrite = 0; 
            ALUSrc = 0; 
            ImmSrc = 2'b10; 
            ResultSrc = 2'bxx;
            Branch = 1;
            AluOp = 2'b01;
            Jump = 0;
        end
        7'b0010011: begin // Immediate
            MemWrite = 0; 
            RegWrite = 1; 
            ALUSrc = 1; 
            ImmSrc = 2'b00; 
            ResultSrc = 2'b00;
            Branch = 0;
            AluOp = 2'b10;
            Jump = 0;
        end
        7'b1101111: begin // Jump
            MemWrite = 0; 
            RegWrite = 1; 
            ALUSrc = 1'bx; 
            ImmSrc = 2'b11; 
            ResultSrc = 2'b10;
            Branch = 0;
            AluOp = 2'bxx;
            Jump = 1;
        end
        default: begin
            MemWrite = 0; 
            RegWrite = 0; 
            ALUSrc = 0; 
            ImmSrc = 2'b00; 
            ResultSrc = 2'b00;
            Branch = 0;
            AluOp = 2'b00;
            Jump = 0;
        end
    endcase
end


always_comb begin

    case(AluOp)
        2'b00: ALUControl = 3'b000; // lw
        2'b01: ALUControl = 3'b001; // sw
        2'b10: begin
            case (funct3)
                3'b000: 
                    if (funct7_5 == 1'b1 && op[5] == 1'b1)
                        ALUControl = 3'b001; // sub
                    else
                        ALUControl = 3'b000; // add
                3'b010: ALUControl = 3'b101; // slt
                3'b110: ALUControl = 3'b011; // or
                3'b111: ALUControl = 3'b010; // and
                default: ALUControl = 3'b000;
            endcase
        end
        default: ALUControl = 3'b000;
    endcase
end

always_comb begin
    PCSrc = (zero & Branch) | Jump;
end



endmodule

