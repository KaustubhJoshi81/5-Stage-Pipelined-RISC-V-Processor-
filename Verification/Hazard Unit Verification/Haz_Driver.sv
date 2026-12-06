class Haz_Driver;
  
  //used to count the number of transactions
  int Haz_no_transactions;
  
  //creating virtual interface handle
  virtual Haz_intf Haz_vif;
  
  //creating mailbox handle
  mailbox Haz_gen2driv;
  
  //constructor
  function new(virtual Haz_intf Haz_vif,mailbox Haz_gen2driv);
    //getting the interface
    this.Haz_vif = Haz_vif;
    //getting the mailbox handles from  environment 
    this.Haz_gen2driv = Haz_gen2driv;
  endfunction
  
  //Reset task, Reset the Interface signals to default/initial values
  task reset;

    $display("[ DRIVER ] ----- Reset Started -----");
    Haz_vif.driver_cb.reset   	  <= 0;
    Haz_vif.driver_cb.Rs1E        <= 0;
    Haz_vif.driver_cb.Rs2E        <= 0;
    Haz_vif.driver_cb.RdM         <= 0;
    Haz_vif.driver_cb.RdW         <= 0;
    Haz_vif.driver_cb.RegWriteM   <= 0;
    Haz_vif.driver_cb.RegWriteW   <= 0;
    Haz_vif.driver_cb.ResultSrcE0 <= 0;
    Haz_vif.driver_cb.Rs1D        <= 0;
    Haz_vif.driver_cb.Rs2D        <= 0;
    Haz_vif.driver_cb.RdE         <= 0;
    Haz_vif.driver_cb.PCSrcE      <= 0;
    Haz_vif.driver_cb.valid 	  <= 0;
    @(Haz_vif.driver_cb)
    $display("[ DRIVER ] ----- Reset Ended   -----");
  endtask
  
  //drivers the transaction items to interface signals
  task main;
    forever begin
      Haz_Transaction Haz_trans;
      Haz_gen2driv.get(Haz_trans);
      @(Haz_vif.driver_cb);
      Haz_vif.driver_cb.reset        <= Haz_trans.reset;
      Haz_vif.driver_cb.Rs1E         <= Haz_trans.Rs1E;
      Haz_vif.driver_cb.Rs2E         <= Haz_trans.Rs2E;     
      Haz_vif.driver_cb.RdM          <= Haz_trans.RdM;
      Haz_vif.driver_cb.RdW          <= Haz_trans.RdW;
      Haz_vif.driver_cb.RegWriteM    <= Haz_trans.RegWriteM; 
      Haz_vif.driver_cb.RegWriteW    <= Haz_trans.RegWriteW; 
      Haz_vif.driver_cb.ResultSrcE0  <= Haz_trans.ResultSrcE0;
      Haz_vif.driver_cb.Rs1D         <= Haz_trans.Rs1D;     
      Haz_vif.driver_cb.Rs2D         <= Haz_trans.Rs2D;     
      Haz_vif.driver_cb.RdE          <= Haz_trans.RdE;      
      Haz_vif.driver_cb.PCSrcE       <= Haz_trans.PCSrcE;
      
      Haz_vif.driver_cb.valid 	     <= 1;
      
      // Wait for the next clocking event
      @(Haz_vif.driver_cb);
      // Indicate the end of the transaction
      Haz_vif.driver_cb.valid 		<= 0;
      
      Haz_trans.display("[ Driver ]");
      Haz_no_transactions++;
    end
  endtask
  
endclass