package mem_pkg;

  class Transaction;

    logic [15:0] address;
    logic [7:0]  data_in;
    logic [8:0]  data_out;
    logic [8:0]  expected_data;
    static int error = 0;
    
    // Constructor
    function new();
    
      address = $urandom;
      data_in = $urandom;
      
    endfunction
    
    // Print data_out with time
    function void print_data_out();
    
        $display("%0t data_out = %h", $time, data_out);
        
    endfunction
    
    // Static function to print error count with time
    static function void print_error();
    
        $display("%0t error = %0d", $time, error);
        
    endfunction
    
    //Function to check class variable expected_data with class variable data_out
    function void check();

      if (expected_data !== data_out) begin
          error++;
          $display("%0t ERROR: expected=%h actual=%h",
                   $time, expected_data, data_out);
      end

    endfunction
    
     
    function Transaction copy();

        copy = new();

        copy.address       = address;
        copy.data_in       = data_in;
        copy.data_out      = data_out;
        copy.expected_data = expected_data;

    endfunction

     

  endclass


endpackage