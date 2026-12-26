`timescale 1ns/1ps

module mini_soc_tb;

    reg clk;
    reg rst;
    reg alu_sel;
    reg mux_sel;
    wire [1:0] soc_out;

    // Instantiate top-level SoC with all ports connected
    mini_soc uut (
        .clk(clk),
        .rst(rst),
        .alu_sel(alu_sel),
        .mux_sel(mux_sel),
        .soc_out(soc_out)
    );

    // Clock generation (10ns period)
    initial begin
        clk = 0;
    end
    always #5 clk = ~clk;

    // Waveform dump and stimulus
    initial begin
        $dumpfile("mini_soc.vcd");
        $dumpvars(0, mini_soc_tb);

        // Initialize inputs
        rst     = 1;
        alu_sel = 0;
        mux_sel = 0;
        #20;

        // Release reset: mux_sel=0 routes count[3:2]
        rst = 0;
        #160;

        // Switch mux_sel=1 to route alu_out
        mux_sel = 1;
        #80;

        // Change alu_sel=1 while mux_sel=1
        alu_sel = 1;
        #80;

        $finish;
    end

    initial begin
        $monitor("Time=%0t | rst=%b | mux_sel=%b | alu_sel=%b | soc_out=%b",
                 $time, rst, mux_sel, alu_sel, soc_out);
    end

endmodule
