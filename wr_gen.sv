class wr_gen;
   wr_tx tx;

   task run();
       //fun of genrator
	   case(fifo_common::test_name)
	       "FULL": begin 
                 writes(`FIFO_SIZE);
		   end
		   "EMPTY": begin
		         fifo_common::wr_gen_count=`FIFO_SIZE;
                 writes(`FIFO_SIZE);
		   end
		   "OVERFLOW": begin 

		   end
		   "UNDERFLOW": begin 

		   end
		   "CONCURRENT": begin 

		   end
	   endcase
   endtask
   task writes(input int N);
       repeat(N) begin 
          tx=new();
		  tx.randomize() with {tx.wr_en==1;};
		 // tx.print("wr_gen");
		  fifo_common::wr_gen2bfm.put(tx);
	   end
   endtask
endclass
