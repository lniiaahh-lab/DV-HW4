module my_mem (mem_if.DUT bus);

 

  logic [8:0] mem_array [int];
  
  always @ (posedge bus.clk) begin
  
    if (bus.write)
      mem_array [bus.address] = {^bus.data_in, bus.data_in};
      
    else if (bus.read)
      bus.data_out = mem_array [bus.address] ;
  
  end

endmodule