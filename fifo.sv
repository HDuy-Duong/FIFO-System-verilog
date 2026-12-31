module fifo (
  input  logic       clk, rst_n, wr_en, rd_en,
  input  logic [7:0] wr_data,
  output logic [7:0] rd_data,
  output logic       full, empty
);
  logic [7:0] mem [0:7];
  logic [3:0] wptr, rptr;

  assign empty   = (wptr == rptr);
  assign full    = ((wptr[3] != rptr[3]) && (wptr[2:0] == rptr[2:0]));
  assign rd_data = mem[rptr[2:0]];

  always_ff @(posedge clk or negedge rst_n)
    if (!rst_n) begin
      wptr <= 0; rptr <= 0;
    end else begin
      if ((wr_en) && (!full)) begin
        mem[wptr[2:0]] <= wr_data;
        wptr <= wptr + 1'b1;
      end  
      if ((rd_en) && (!empty)) begin
	rptr <= rptr + 1'b1;
      end
    end
endmodule
