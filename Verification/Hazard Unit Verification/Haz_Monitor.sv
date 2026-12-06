class Haz_Monitor;
  
  virtual Haz_intf Haz_vif;
  
  mailbox Haz_mon2scb;
  
  function new(virtual Haz_intf Haz_vif, mailbox Haz_mon2scb);
  	//from testbench
    this.Haz_vif = Haz_vif;
    //from environment
    this.Haz_mon2scb = Haz_mon2scb;
  endfunction
  
  task main;
    forever begin
      Haz_Transaction Haz_trans;
      Haz_trans = new();
      @(Haz_vif.monitor_cb);
      if(Haz_vif.monitor_cb.valid) begin
        Haz_trans.reset        = Haz_vif.monitor_cb.reset;
        Haz_trans.Rs1E         = Haz_vif.monitor_cb.Rs1E;
        Haz_trans.Rs2E         = Haz_vif.monitor_cb.Rs2E;      
        Haz_trans.RdM          = Haz_vif.monitor_cb.RdM;
        Haz_trans.RdW          = Haz_vif.monitor_cb.RdW;
        Haz_trans.RegWriteM    = Haz_vif.monitor_cb.RegWriteM; 
        Haz_trans.RegWriteW    = Haz_vif.monitor_cb.RegWriteW; 
        Haz_trans.ResultSrcE0  = Haz_vif.monitor_cb.ResultSrcE0;
        Haz_trans.Rs1D         = Haz_vif.monitor_cb.Rs1D;     
        Haz_trans.Rs2D         = Haz_vif.monitor_cb.Rs2D;     
        Haz_trans.RdE          = Haz_vif.monitor_cb.RdE;      
        Haz_trans.PCSrcE       = Haz_vif.monitor_cb.PCSrcE;   
        
        Haz_trans.ForwardAE    = Haz_vif.monitor_cb.ForwardAE;   
        Haz_trans.ForwardBE	   = Haz_vif.monitor_cb.ForwardBE;	 
        Haz_trans.StallF       = Haz_vif.monitor_cb.StallF;
        Haz_trans.StallD       = Haz_vif.monitor_cb.StallD;	 
        Haz_trans.FlushD       = Haz_vif.monitor_cb.FlushD;
        Haz_trans.FlushE       = Haz_vif.monitor_cb.FlushE;   
        Haz_mon2scb.put(Haz_trans);
        Haz_trans.display("[ Monitor ]");
      end
    end
  endtask
  
endclass