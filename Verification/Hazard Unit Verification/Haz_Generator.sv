class Haz_Generator;
  
  //declaring transaction class 
  rand Haz_Transaction Haz_trans;
  
  //repeat count, to specify number of items to generate
  int  Haz_repeat_count;
  
  //mailbox, to generate and send the packet to driver
  mailbox Haz_gen2driv;
  
  //event, to indicate the end of transaction generation
  event Haz_ended;
  
  //constructor
  function new(mailbox Haz_gen2driv);
    //getting the mailbox handle from env, in order to share the transaction packet between the generator and driver, the same mailbox is shared between both.
    this.Haz_gen2driv = Haz_gen2driv;
  endfunction
  
  //main task, generates(create and randomizes) the repeat_count number of transaction packets and puts into mailbox
  task main();
    repeat(Haz_repeat_count) begin
    Haz_trans = new();
      if( !Haz_trans.randomize() ) $fatal("Gen:: transaction randomization failed");
      Haz_trans.display("[ Generator ]");
      Haz_gen2driv.put(Haz_trans);
    end
    -> Haz_ended; //triggering indicatesthe end of generation
  endtask
  
endclass