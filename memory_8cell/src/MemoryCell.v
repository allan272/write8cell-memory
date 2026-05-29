// Simple one-bit memory cell with write enable and select enable
module MemoryCell (
    input wire clk,
    input wire we,
    input wire sel,
    input wire d,
    output reg q
);

    always @(posedge clk) begin
        if (we && sel) begin
            q <= d;
        end
    end

endmodule
