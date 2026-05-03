module top;

  bit clk = 0;

  // 10 MHz Clock
  
  always #50 clk = ~clk;

  // Instantiate Interface

  mem_if bus(clk);

  // Instantiate DUT

  my_mem dut(bus);

  // Instantiate Program Testbench

  test tb(bus);
  
  initial begin
   
      $fsdbDumpfile("waves.fsdb");  
      $fsdbDumpvars(0, top); 
    
  end

endmodule