`timescale 1ns / 1ps

module oscilatorTB;
    reg clk;
    wire[11:0] osc_output;
    wire[11:0] t;
    oscilator dut (
        (clk),
        (osc_output),
        t
    );   

    initial clk = 0;
    always #10 clk = ~clk;    
    initial begin
        $display("Testing clk magik");
        $monitor("Output: %d at t=%d",osc_output,t);
        #10000
        $finish;
    end
endmodule