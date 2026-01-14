module alu_control (
    input  wire [1:0] alu_op,
    input  wire [5:0] funct,
    output reg  [3:0] alu_ctrl
);

    always @(*) begin
        case (alu_op)
            2'b00: alu_ctrl = 4'b0000; // ADD (lw, sw)
            2'b01: alu_ctrl = 4'b0001; // SUB (beq)
            2'b10: begin               // R-type
                case (funct)
                    6'b100000: alu_ctrl = 4'b0000; // ADD
                    6'b100010: alu_ctrl = 4'b0001; // SUB
                    6'b100100: alu_ctrl = 4'b0010; // AND
                    6'b100101: alu_ctrl = 4'b0011; // OR
                    6'b100110: alu_ctrl = 4'b0100; // XOR
                    6'b101010: alu_ctrl = 4'b0101; // SLT
                    default:   alu_ctrl = 4'b1111; // INVALID
                endcase
            end
            default: alu_ctrl = 4'b1111;
        endcase
    end

endmodule
