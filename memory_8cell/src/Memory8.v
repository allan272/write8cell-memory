// 8-cell single-bit memory using 8 MemoryCell instances.
// This design is smaller and easier to visualize than the original 36-cell version.
module Memory8 (
    input wire clk,
    input wire we,
    input wire [2:0] addr,
    input wire d_in,
    output wire q_out
);

    wire [7:0] cell_q;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : MEM_CELL
            localparam integer IDX = i;
            MemoryCell cell_i (
                .clk(clk),
                .we(we),
                .sel(addr == IDX),
                .d(d_in),
                .q(cell_q[IDX])
            );
        end
    endgenerate

    reg q_out_reg;
    always @* begin
        case (addr)
            3'd0: q_out_reg = cell_q[0];
            3'd1: q_out_reg = cell_q[1];
            3'd2: q_out_reg = cell_q[2];
            3'd3: q_out_reg = cell_q[3];
            3'd4: q_out_reg = cell_q[4];
            3'd5: q_out_reg = cell_q[5];
            3'd6: q_out_reg = cell_q[6];
            3'd7: q_out_reg = cell_q[7];
            default: q_out_reg = 1'b0;
        endcase
    end

    assign q_out = q_out_reg;

endmodule
