`timescale 1ns / 1ps
module counter (
    input clk, rst,         
    output reg [3:0] count        
);
    always @(posedge clk) begin
        if (rst)
            count <= 4'b0000;   
        else if (count < 4'b1001)
            count <= count + 1; 
        else
            count <= 4'b0000; 
            end
endmodule
module seven_seg_decoder (
    input [3:0] digit,  
    output reg [6:0] seg 
);
    always @(*) begin
        case (digit)
            4'b0000: seg = 7'b0000001; 
            4'b0001: seg = 7'b1001111; 
            4'b0010: seg = 7'b0010010; 
            4'b0011: seg = 7'b0000110; 
            4'b0100: seg = 7'b1001100; 
            4'b0101: seg = 7'b0100100; 
            4'b0110: seg = 7'b0100000; 
            4'b0111: seg = 7'b0001111; 
            4'b1000: seg = 7'b0000000; 
            4'b1001: seg = 7'b0000100; 
            default: seg = 7'b1111111; 
        endcase
        end
endmodule
module clock_divider (
    input clk,             
    output reg slow_clk    
);
    reg [26:0] count = 0;

    always @(posedge clk) begin
        count <= count + 1;
        if (count == 50000000) begin  
            slow_clk <= ~slow_clk;
            count <= 0;
        end
        end
endmodule
module counter_seven_seg (
    input clk, rst, 
    output [6:0] seg,  
    output [7:0] an,
    output wire dp   
);
    wire slow_clk;
    wire [3:0] count;

    
    clock_divider clk_div (
        .clk(clk),
        .slow_clk(slow_clk)
    );

    
    counter counter_inst (
        .clk(slow_clk),
        .rst(rst),
        
        .count(count)
    );

    
    seven_seg_decoder decoder_inst (
        .digit(count),
        .seg(seg)
    );

    assign an = 8'b11111110;
    assign dp = 1;
endmoduleS
                