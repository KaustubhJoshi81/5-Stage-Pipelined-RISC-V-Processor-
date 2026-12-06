import "DPI-C" function void Haz_refmodel(
input int unsigned reset, input int unsigned Rs1E, input int unsigned Rs2E, input int unsigned RdM, input int unsigned RdW, input int unsigned RegWriteM, input int unsigned RegWriteW, 
output int unsigned ForwardAE, output int unsigned ForwardBE,
input int unsigned ResultSrcE0, input int unsigned Rs1D, input int unsigned Rs2D, input int unsigned RdE, 
output int unsigned StallF, output int unsigned StallD, 
input int unsigned PCSrcE0,
output int unsigned FlushD, output int unsigned FlushE
);

class Haz_Scoreboard;
  
  mailbox Haz_mon2scb;
  
  int Haz_no_transactions;
  int Haz_pass_count;
  int Haz_fail_count;
  
  function new(mailbox Haz_mon2scb);
    this.Haz_mon2scb = Haz_mon2scb;
  endfunction
  
  task main();
    Haz_Transaction Haz_trans;
    bit [1:0] ForwardAE_expected, ForwardBE_expected;	  
    bit       StallD_expected, StallF_expected, FlushD_expected, FlushE_expected;
    
    forever begin
      Haz_mon2scb.get(Haz_trans);
      
      Haz_refmodel(
      Haz_trans.reset, Haz_trans.Rs1E, Haz_trans.Rs2E, Haz_trans.RdM, Haz_trans.RdW,
      Haz_trans.RegWriteM, Haz_trans.RegWriteW, ForwardAE_expected, ForwardBE_expected,
      Haz_trans.ResultSrcE0, Haz_trans.Rs1D, Haz_trans.Rs2D, Haz_trans.RdE, 
      StallF_expected, StallD_expected, Haz_trans.PCSrcE, FlushD_expected,
      FlushE_expected
      );
      
      if(
      ForwardAE_expected == Haz_trans.ForwardAE && 
      ForwardBE_expected == Haz_trans.ForwardBE && 
      StallF_expected == Haz_trans.StallF && 
      StallD_expected == Haz_trans.StallD && 
      FlushD_expected == Haz_trans.FlushD && 
      FlushE_expected == Haz_trans.FlushE
      )
        	Haz_pass_count++;
      else begin
        $error({
        "[SCB] CONTROLLER MISMATCH #%0d:\n",
        "reset   = %0d |",
        "Rs1E = %0d |",
		"Rs2E = %0d |",
		"RdM = %0d |",
		"RdW = %0d |",
		"RegWriteM = %0d |",
        "RegWriteW = %0d |",  
		"ResultSrcE0 = %0d |",
        "Rs1D = %0d |",
		"Rs2D = %0d |",
		"RdE = %0d |",
        "PCSrcE0 = %0d |",
        "ForwardAE = %0d |",
		"ForwardBE = %0d |",
        "ForwardAE_expected   = %0b, got ForwardAE   = %0b | ",
        "ForwardBE_expected   = %0b, got ForwardBE   = %0b | ",
        "StallF_expected      = %0b, got StallF      = %0b | ",
        "StallD_expected      = %0b, got StallD      = %0b | ",
        "FlushD_expected      = %0b, got FlushD      = %0b | ",
        "FlushE_expected      = %0b, got FlushE      = %0b | "
        },
        Haz_no_transactions, Haz_trans.reset, Haz_trans.Rs1E, 
        Haz_trans.Rs2E, Haz_trans.RdM, Haz_trans.RdW,
        Haz_trans.RegWriteM, Haz_trans.RegWriteW, 
        Haz_trans.ResultSrcE0, 
        Haz_trans.Rs1D, Haz_trans.Rs2D,Haz_trans.RdE, 
        Haz_trans.PCSrcE,
        ForwardAE_expected, Haz_trans.ForwardAE,
        ForwardBE_expected, Haz_trans.ForwardBE,
        StallF_expected,    Haz_trans.StallF,
        StallD_expected,    Haz_trans.StallD,
        FlushD_expected,    Haz_trans.FlushD,
        FlushE_expected,    Haz_trans.FlushE
    );
        	Haz_fail_count++;
      end
      Haz_no_transactions++;
      Haz_trans.display("[ Scoreboard ]");
    end
  endtask
  
  function void report();
    real pct;
    pct = (Haz_no_transactions == 0) ? 0.0: (100.0 * Haz_pass_count)/Haz_no_transactions;
 
    $display("==================================================");
    $display(" SCOREBOARD SUMMARY");
    $display("   Total transactions : %0d", Haz_no_transactions);
    $display("   Passed             : %0d", Haz_pass_count);
    $display("   Failed             : %0d", Haz_fail_count);
    $display("   Correct results    : %0.2f %%", pct);
    if (Haz_fail_count == 0 && Haz_no_transactions > 0)
      $display("   TEST PASSED");
    else
      $display("   TEST FAILED");
    $display("==================================================");
    
  endfunction
  
endclass