class rd_gen;
   rd_tx tx;

   task run();
       //fun of genrator
	   	   case(fifo_common::test_name)
	       "FULL": begin 

		   end
		   "EMPTY": begin 
		         wait(fifo_common::wr_gen_count==fifo_common::wr_bfm_count);
                 reads(`FIFO_SIZE );
		   end
		   "OVERFLOW": begin 

		   end
		   "UNDERFLOW": begin 

		   end
		   "CONCURRENT": begin 

		   end

	   endcase

   endtask
   task reads(input int N );
        repeat(N) begin 
           tx=new();
		   tx.randomize() with {tx.rd_en==1;};
		  // tx.print("rd_gen");
		   fifo_common::rd_gen2bfm.put(tx);
		end
   endtask
endclass
