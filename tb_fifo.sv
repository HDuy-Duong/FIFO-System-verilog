module tb_fifo;
  logic clk = 0, rst_n = 0, wr_en = 0, rd_en = 0;
  logic [7:0] wr_data = 0, rd_data;
  logic full, empty;
  logic [7:0] mau[0:1023];
  int dau = 0, cuoi = 0, errors = 0;
  fifo dut(.*);
  always #5 clk = ~clk;

  task buoc(input logic w, input logic r);
    int so;
    @(negedge clk);
    wr_en = w; rd_en = r; wr_data = $urandom;
    so = cuoi - dau;
    if (full !== (so == 8) || empty !== (so == 0)) begin
      errors++;
      if (errors < 5) $display("sai co: dang chua %0d, full=%b empty=%b", so, full, empty);
    end
    if (r && so > 0) begin
      if (rd_data !== mau[dau]) begin
        errors++;
        if (errors < 5) $display("sai du lieu: doc %h, dung la %h", rd_data, mau[dau]);
      end
      dau++;
    end
    if (w && so < 8) begin mau[cuoi] = wr_data; cuoi++; end
  endtask

  initial begin
    repeat (2) @(negedge clk);
    rst_n = 1;
    repeat (10) buoc(1, 0);
    repeat (10) buoc(0, 1);
    repeat (500) buoc($urandom, $urandom);
    if (errors == 0) $display("PASS"); else $display("FAIL: %0d loi", errors);
    $finish;
  end
endmodule
