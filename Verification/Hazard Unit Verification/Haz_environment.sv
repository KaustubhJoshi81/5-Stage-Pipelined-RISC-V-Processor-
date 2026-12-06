`include "Haz_Transaction.sv"
`include "Haz_Generator.sv"
`include "Haz_Driver.sv"
`include "Haz_Monitor.sv"
`include "Haz_Scoreboard.sv"

class Haz_Environment;
  
  //generator, driver, monitor, scoreboard instance
  Haz_Generator  gen;
  Haz_Driver     driv;
  Haz_Monitor 	 mon;
  Haz_Scoreboard scb;
  
  //mailbox handle's
  mailbox Haz_gen2driv;
  mailbox Haz_mon2scb;
  
  //virtual interface
  virtual Haz_intf Haz_vif;
  
  //constructor
  function new(virtual Haz_intf Haz_vif);
    //get the interface from test
    this.Haz_vif = Haz_vif;
    
    //creating the mailbox (Same handle will be shared across generator and driver)
    Haz_gen2driv = new();
    Haz_mon2scb = new();
    //creating generator, driver, monitor, scoreboard
    gen  = new(Haz_gen2driv);
    driv = new(Haz_vif,Haz_gen2driv);
    mon  = new(Haz_vif, Haz_mon2scb);
    scb  = new(Haz_mon2scb);
  endfunction
  
  task pre_test();
    driv.reset();
  endtask
  
  task test();
    fork 
    gen.main();
    driv.main();
    mon.main();
    scb.main();
    join_any
  endtask
  
  task post_test();
    wait(gen.Haz_ended.triggered);
    wait(gen.Haz_repeat_count == driv.Haz_no_transactions);
    wait(gen.Haz_repeat_count == scb.Haz_no_transactions);
  endtask  
  
  //run task
  task run;
    pre_test();
    test();
    post_test();
    scb.report();
    $finish;
  endtask
  
endclass