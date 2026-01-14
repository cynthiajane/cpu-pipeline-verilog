module instruction_memory (
    input  wire [31:0] addr,
    output wire [31:0] instr
);

    reg [31:0] mem [0:255];

    initial begin
        // Example program
        mem[0] = 32'h00000033; // ADD
        mem[1] = 32'h00000013; // ADDI
        mem[2] = 32'h00000063; // BEQ
    end

    assign instr = mem[addr[9:2]]; // word-aligned

endmodule
