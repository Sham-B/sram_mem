`timescale 1ns / 1ps
module tb_top_sram();
 reg clk;
    reg reset;
    reg cmd;
    reg [3:0] addr;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire we;
    
    top_sram uut (
        .clk(clk),
        .reset(reset),
        .cmd(cmd),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out),
        .we(we)
    );
    always #5 clk = ~clk;
    initial begin
        clk= 0;
        reset= 1;
        cmd= 0;
        addr= 0;
        data_in= 0;
        
        // Apply reset
        #10;
        reset= 0;

        // WRITE operation
        #10;
        cmd= 1;          
        addr= 4'd2;
        data_in= 8'b10101010;
        
        #10;
        cmd= 1;
        addr= 4'd3;
        data_in= 8'b11110000;
        
        // READ operation
        #10;
        cmd= 0;         
        addr= 4'd2;
        #10;
        addr= 4'd3;
        #20;
        $stop;
    end
endmodule
