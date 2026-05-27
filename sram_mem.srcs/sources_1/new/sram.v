`timescale 1ns/1ps

module sram(
    input clk,
    input we,
    input [3:0] addr,
    input [7:0] data_in,
    output reg [7:0] data_out
);
    reg [7:0] memory [0:15];
    integer i;
    // Initialize memory to avoid X states
    initial begin
        for (i=0;i<16;i=i+1)
        memory[i]=8'h00;
    end
always @(posedge clk) begin
    if (we)
        memory[addr]<= data_in; // Write data to memory if write enable is high
        data_out<= memory[addr]; 
    end
endmodule