`timescale 1ns/1ps
module piso_8bit(
    input clk,
    input load_n,
    input serial_in,
    input [7:0] parallel_in,
    output reg qh,
    output reg qh_n
);
reg [7:0] shift_reg;
always @(posedge clk) begin
    if(!load_n) begin
        shift_reg <= parallel_in;
        qh <= parallel_in[7];
        qh_n <= ~parallel_in[7];
    end else begin
        qh <= shift_reg[7];
        qh_n <= ~shift_reg[7];
        shift_reg <= {shift_reg[6:0], serial_in};
    end
end
endmodule


