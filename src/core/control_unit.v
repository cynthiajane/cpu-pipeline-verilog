module control_unit (
    input  wire [6:0] opcode,

    output reg  reg_write,
    output reg  mem_read,
    output reg  mem_write,
    output reg  alu_src,
    output reg  mem_to_reg,
    output reg  branch,
    output reg  [1:0] alu_op
);

    always @(*) begin
        // Default values (VERY IMPORTANT)
        reg_write  = 0;
        mem_read  = 0;
        mem_write = 0;
        alu_src   = 0;
        mem_to_reg= 0;
        branch    = 0;
        alu_op    = 2'b00;

        case (opcode)

            // R-type (add, sub, and, or)
            7'b0110011: begin
                reg_write = 1;
                alu_src  = 0;
                alu_op   = 2'b10;
            end

            // Load word (LW)
            7'b0000011: begin
                reg_write  = 1;
                mem_read  = 1;
                alu_src   = 1;
                mem_to_reg= 1;
                alu_op    = 2'b00;
            end

            // Store word (SW)
            7'b0100011: begin
                mem_write = 1;
                alu_src   = 1;
                alu_op    = 2'b00;
            end

            // Branch equal (BEQ)
            7'b1100011: begin
                branch = 1;
                alu_op = 2'b01;
            end

            default: begin
                // Do nothing
            end
        endcase
    end

endmodule
