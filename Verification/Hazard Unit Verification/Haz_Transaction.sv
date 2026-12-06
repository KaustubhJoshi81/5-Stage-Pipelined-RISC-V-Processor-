class Haz_Transaction;
  
  //declaring the transaction items
  rand bit       reset;
  rand bit [4:0] Rs1E;
  rand bit [4:0] Rs2E;
  rand bit [4:0] RdM;
  rand bit [4:0] RdW;
  rand bit       RegWriteM, RegWriteW;
  bit      [1:0] ForwardAE, ForwardBE;
  
  rand bit       ResultSrcE0;
  rand bit [4:0] Rs1D;
  rand bit [4:0] Rs2D;
  rand bit [4:0] RdE;
  bit            StallF, StallD;
  
  rand bit [1:0] PCSrcE;
  bit            FlushD, FlushE;
  static bit verbose = 0;
  
  function void display(string name);
    if(!verbose)
      return;
    $display("-------------------------");
    $display("- %s ",name);
    $display("-------------------------");
    //$display("- a = %0d, b = %0d, s = %0d",SrcAE ,SrcBE, ALUControlE);
    //$display("- y = %0d, Z = %0d, OV = %0d, CY = %0d, N = &0d, lts = %0d, ltu = %0d",
    //         ALUResultE, Z, OV, CY, N, lts, ltu);
    //$display("-------------------------");
  endfunction
endclass