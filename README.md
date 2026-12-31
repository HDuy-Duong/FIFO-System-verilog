# FIFO đồng bộ bằng SystemVerilog

FIFO 8 ô, mỗi ô 8 bit, dùng chung một clock. Con trỏ 4 bit: 3 bit chọn ô, 1 bit đếm vòng để phân biệt đầy và rỗng.

## Cách chạy (Icarus Verilog)
    iverilog -g2012 -o sim.vvp tb_fifo.sv fifo.sv && vvp sim.vvp

## Kiểm tra
Testbench so với mô hình tham chiếu: ghi quá đầy, đọc quá rỗng, rồi 500 chu kỳ đọc ghi ngẫu nhiên; kiểm tra dữ liệu, `full` và `empty`.
