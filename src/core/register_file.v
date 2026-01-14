module register_file (
    input  wire        clk,
    input  wire        reset,

    // Read ports
    input  wire [4:0]  read_reg1,
    input  wire [4:0]  read_reg2,
    output wire [31:0] read_data1,
    output wire [31:0] read_data2,

    // Write port
    input  wire        reg_write,
    input  wire [4:0]  write_reg,
    input  wire [31:0] write_data
);

    reg [31:0] registers [0:31];
    integer i;

    // Write logic (clocked)
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                registers[i] <= 32'b0;
        end
        else if (reg_write && write_reg != 0) begin
            registers[write_reg] <= write_data;
        end
    end

    // Read logic (combinational)
    assign read_data1 = (read_reg1 == 0) ? 32'b0 : registers[read_reg1];
    assign read_data2 = (read_reg2 == 0) ? 32'b0 : registers[read_reg2];

endmodule
