program automatic test(mem_if bus);

  import mem_pkg::*;

  Transaction drv_q[$];
  Transaction exp_q[$];
  Transaction mon_q[$];

  // Generator
  task generator();
  
      Transaction tr;
  
      repeat(5) begin
          tr = new();
  
          tr.expected_data = {^tr.data_in, tr.data_in};
          $display("%0t GEN: addr=%h data_in=%h expected=%h",
                 $time, tr.address, tr.data_in, tr.expected_data);
  
          drv_q.push_back(tr.copy());
          exp_q.push_back(tr.copy());
      end
  
  endtask

// Driver
  task driver();
  
      Transaction tr;
      
      // Initialize signals to 0 to prevent 'X' propagation at time 0
      
      bus.cb.write   <= 0;
      bus.cb.read    <= 0;
      bus.cb.address <= 0;
      bus.cb.data_in <= 0;
      @(bus.cb);
      
  
      repeat(5) begin
  
          wait(drv_q.size() > 0);
          tr = drv_q.pop_front();
  
          // write
          bus.cb.write   <= 1;
          bus.cb.read    <= 0;
          bus.cb.address <= tr.address;
          bus.cb.data_in <= tr.data_in;

          @(bus.cb);

          // read
          bus.cb.write <= 0;
          bus.cb.read  <= 1;
          @(bus.cb);

        

          // idle
          bus.cb.write <= 0; // Ensure write stays 0
          bus.cb.read  <= 0;
          @(bus.cb);
  
      end
  
  endtask

// Monitor
  task monitor();
  
      Transaction tr;
      @(bus.cb);
  
       repeat(5) begin
          // Wait exactly 3 cycles to match the driver's behavior
          @(bus.cb); 
          @(bus.cb); 
          @(bus.cb); 
          
          tr = new();
          tr.data_out = bus.cb.data_out; 
          mon_q.push_back(tr); 
          
  
       end
  
  endtask

// Checker
  task checker();
  
      Transaction exp_tr;
      Transaction got_tr;
  
      repeat(5) begin
  
          wait(exp_q.size()>0 && mon_q.size()>0);
  
          exp_tr = exp_q.pop_front();
          got_tr = mon_q.pop_front();
  
          exp_tr.data_out = got_tr.data_out;
  
          $display("%0t CHECK: expected=%h actual=%h",
               $time, exp_tr.expected_data, exp_tr.data_out);
               
          exp_tr.check();
  
      end
  
      Transaction::print_error();
  
  endtask


  initial begin
      fork
          generator();
          driver();
          monitor();
          checker();
      join
  
      $finish;
  end

endprogram
