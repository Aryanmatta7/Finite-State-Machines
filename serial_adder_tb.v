module serial_test;

reg a, b, clk, reset; 
wire sum;

serial_adder dut (a, b, clk, reset, sum);

initial 
  begin
    $dumpfile("serial_adder.vcd");
    $dumpvars(0, serial_test);
    $monitor($time, "a=%b, b=%b sum=%b", a,b,sum);

    clk = 1'b0; reset = 1'b1;
    #12 reset = 0;
  end

always #5 clk = ~clk;

initial begin
    reset = 1;
    a = 0;
    b = 0;

    #14 a = 0; b = 1;
    #10 a = 1; b = 1;
    #10 a = 1; b = 0;
    #10 a = 0; b = 0;
    #60 $finish;
end
endmodule

// iverilog -o .\serial_adder.vvp .\serial_adder.v .\serial_adder_tb.v 