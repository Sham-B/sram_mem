`timescale 1ns / 1ps 

module top_sram( 
    input clk, 
    input reset, 
    input cmd, 
    input [3:0] addr, 
    input [7:0] data_in, 
    output [7:0] data_out, 
    output we 
); 
    controller ctrl ( 
    .clk(clk), 
    .reset(reset), 
    .cmd(cmd), 
    .we(we) 
    ); 
    
    sram mem ( 
    .clk(clk), 
    .we(we), 
    .addr(addr), 
    .data_in(data_in), 
    .data_out(data_out) 
    ); 
    
endmodule