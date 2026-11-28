module test_sequence;

  reg x, clk, reset;
  wire z;

  sequence_detector_1 dut (x, clk, reset, z);

  initial 
   begin
    $dumpfile("sequence_detector_1.vcd");
    $dumpvars(0, test_sequence);

    clk = 1'b0; reset = 1'b1;
    #15 reset = 1'b0;
   end

   always #5 clk = ~clk;

   initial 
    begin
        #12 x = 0; #10 x = 1; #10 x = 0; #10 x = 1;
        #10 x = 0; #10 x = 1; #10 x = 0; #10 x = 0;
        #10 x = 1; #10 x = 0; #10 x = 0; #10 x = 1;
        #10 $finish;
    end
endmodule