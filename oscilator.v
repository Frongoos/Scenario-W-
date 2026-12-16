
`timescale 1ns  /1ps
module oscilator(
    input wire clk,
    output reg[11:0] osc_output,
    output reg[11:0] t
);     //fuck it LUT time

parameter LUT_length = 25;
parameter LUT_length2x = LUT_length*2;
parameter LUT_length3x = LUT_length*3;
parameter LUT_length4x = LUT_length*4;

parameter prescale =12;

 reg[11:0] LUT[0:LUT_length-1];



initial begin
    t = 12'd0;
  
LUT[ 0 ] = 12'b000000000000;
LUT[ 1 ] = 12'b000000000100;
LUT[ 2 ] = 12'b000000001000;
LUT[ 3 ] = 12'b000000001100;
LUT[ 4 ] = 12'b000000010000;
LUT[ 5 ] = 12'b000000010100;
LUT[ 6 ] = 12'b000000011000;
LUT[ 7 ] = 12'b000000011011;
LUT[ 8 ] = 12'b000000011111;
LUT[ 9 ] = 12'b000000100010;
LUT[ 10 ] = 12'b000000100110;
LUT[ 11 ] = 12'b000000101001;
LUT[ 12 ] = 12'b000000101100;
LUT[ 13 ] = 12'b000000101111;
LUT[ 14 ] = 12'b000000110001;
LUT[ 15 ] = 12'b000000110100;
LUT[ 16 ] = 12'b000000110110;
LUT[ 17 ] = 12'b000000111000;
LUT[ 18 ] = 12'b000000111010;
LUT[ 19 ] = 12'b000000111100;
LUT[ 20 ] = 12'b000000111101;
LUT[ 21 ] = 12'b000000111110;
LUT[ 22 ] = 12'b000000111111;
LUT[ 23 ] = 12'b000000111111;
LUT[ 24 ] = 12'b000001000000;

end
always @(posedge clk) begin


    t = t+12'd12;
    if (t >= LUT_length4x - 1) begin
         t = 12'd0;
    end
    if (t < LUT_length) begin
         osc_output <= LUT[t];
    
   // else if (t<LUT_length2x ) begin
   //      osc_output <= LUT[LUT_length2x - t];
    end else if (t < LUT_length2x) begin
        osc_output <= LUT[(LUT_length2x-1)-t];
    end else if (t < LUT_length3x) begin
        osc_output <= ~LUT[t-LUT_length2x] +  12'd1;
    end else begin
        osc_output <= ~LUT[(LUT_length4x - 1) - t] + 12'd1;
    end
end    

endmodule 