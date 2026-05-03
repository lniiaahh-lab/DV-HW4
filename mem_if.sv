interface mem_if(input bit clk);

  logic write;
  logic read;
  logic [7:0]  data_in;
  logic [15:0] address;
  logic [8:0]  data_out;

  always @(posedge clk) begin
    if (write && read)
        $error("%0t ERROR: read and write active together", $time);
  end
  
  clocking cb @(posedge clk);

    output write;
    output read;
    output data_in;
    output address;

    input data_out;

  endclocking
  
  
  modport DUT (
  
    input clk,
    input write,
    input read,
    input data_in,
    input address,
    output data_out
);



endinterface