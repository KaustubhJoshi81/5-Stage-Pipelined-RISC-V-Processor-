interface Haz_intf(input logic clk,intfrst);
  
  //declaring the signals
  logic       reset;
  logic [4:0] Rs1E;
  logic [4:0] Rs2E;
  logic [4:0] RdM;
  logic [4:0] RdW;
  logic       RegWriteM, RegWriteW;
  logic [1:0] ForwardAE, ForwardBE;

  logic       ResultSrcE0;
  logic [4:0] Rs1D;
  logic [4:0] Rs2D;
  logic [4:0] RdE;
  logic       StallF, StallD;

  logic [1:0] PCSrcE;
  logic       FlushD, FlushE;
  logic       valid;
  
  clocking driver_cb@(posedge clk);
    default input #1step output #2ns;
    input ForwardAE, ForwardBE, StallF, StallD, FlushD, FlushE;
    output reset, Rs1E, Rs2E, RdM, RdW, RegWriteM, RegWriteW, ResultSrcE0, 
		   Rs1D, Rs2D, RdE, PCSrcE, valid;
  endclocking
  
  clocking monitor_cb@(posedge clk);
    input #1step reset, Rs1E, Rs2E, RdM, RdW, RegWriteM, RegWriteW, ResultSrcE0, 
		   Rs1D, Rs2D, RdE, PCSrcE, valid, ForwardAE, ForwardBE, StallF, StallD, 			 FlushD, FlushE;
  endclocking
  
endinterface