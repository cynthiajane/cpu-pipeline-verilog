module if_stage (
    input  wire        clk,
    input  wire        reset,
    input  wire        pc_src,
    input  wire [31:0] pc_branch,
    output reg  [31:0] pc,
    output wire [31:0] pc_plus4
);

    assign pc_plus4 = pc + 4;

    always @(posedge clk) begin
        if (reset)
            pc <= 0;
        else if (pc_src)
            pc <= pc_branch;
        else
            pc <= pc_plus4;
    end

endmodule
