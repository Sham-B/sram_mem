`timescale 1ns / 1ps 

module controller( 
    input clk, 
    input reset, 
    input cmd,  
    output reg we 
    );  
always @(posedge clk or posedge reset) begin 
    if (reset) 
        we<= 0; 
    else begin 
        if(cmd) 
            we<= 1;   // write enable
        else 
            we<= 0;   // read enable 
        end 
    end 
endmodule