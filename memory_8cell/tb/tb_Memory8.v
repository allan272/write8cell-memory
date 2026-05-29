`timescale 1ns / 1ps

module tb_Memory8;

    reg clk;
    reg we;
    reg [2:0] addr;
    reg d_in;
    wire q_out;

    Memory8 uut (
        .clk(clk),
        .we(we),
        .addr(addr),
        .d_in(d_in),
        .q_out(q_out)
    );

    initial begin
        clk = 0;
        we = 0;
        addr = 3'd0;
        d_in = 1'b0;

        $dumpfile("memory_8cell.vcd");
        $dumpvars(0, tb_Memory8);

        #10;
        // Write 1 into address 3
        addr = 3'd3;
        d_in = 1'b1;
        we = 1;
        #10;
        we = 0;

        // Read address 3
        addr = 3'd3;
        #10;

        // Write 1 into address 6
        addr = 3'd6;
        d_in = 1'b1;
        we = 1;
        #10;
        we = 0;

        // Read address 6
        addr = 3'd6;
        #10;

        // Read address 0 (should remain 0)
        addr = 3'd0;
        #10;

        // Read address 3 again (should still be 1)
        addr = 3'd3;
        #10;

        $finish;
    end

    always #5 clk = ~clk;

endmodule
