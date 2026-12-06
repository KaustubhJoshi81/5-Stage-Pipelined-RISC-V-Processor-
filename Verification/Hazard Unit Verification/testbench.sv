`include "Haz_Interface.sv"
`include "Haz_test.sv"

module tbench_top;
  
  //clock and reset signal declaration
  bit clk;
  bit reset;
  
  //clock generation
  always #10 clk = ~clk;
  
  //reset Generation
  initial begin
    reset = 1;
    #2 reset =0;
  end
  
  
  //creatinng instance of interface, in  order to connect DUT and testcase
  Haz_intf i_intf(clk,reset);
  
  //Testcase instance, interface handle is passed to test as an argument
  test t1(i_intf);
  
  //DUT instance, interface signals are connected to the DUT ports
  HazardUnit DUT (
    .reset(i_intf.reset),
    .Rs1E(i_intf.Rs1E),
    .Rs2E(i_intf.Rs2E),
    .RdM(i_intf.RdM),
    .RdW(i_intf.RdM),
    .RegWriteM(i_intf.RegWriteM),
    .RegWriteW(i_intf.RegWriteW),
    .ForwardAE(i_intf.ForwardAE),
    .ForwardBE(i_intf.ForwardBE),
    .ResultSrcE0(i_intf.ResultSrcE0),
    .Rs1D(i_intf.Rs1D),
    .Rs2D(i_intf.Rs2D),
    .RdE(i_intf.RdE),
    .StallF(i_intf.StallF),
    .StallD(i_intf.StallD),
    .PCSrcE(i_intf.PCSrcE),
    .FlushD(i_intf.FlushD),
    .FlushE(i_intf.FlushE)
   );
  
  //enabling the wave dump
  initial begin 
    $dumpfile("dump.vcd"); $dumpvars;
  end
endmodule

