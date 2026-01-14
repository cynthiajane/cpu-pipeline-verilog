module cpu_tb;

    reg clk, reset;

    cpu_top uut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("waveforms.vcd");
        $dumpvars(0, cpu_tb);

        clk = 0;
        reset = 1;
        #20 reset = 0;

        #200 $finish;
    end

endmodule
