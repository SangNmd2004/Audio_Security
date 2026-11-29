`timescale 1ns / 1ps

module tb();

    // Các tín hiệu ngõ ra mới (Thay cho cổng P_0 cũ)
    wire [0:0] DAC_CLK_N;
    wire [0:0] DAC_CLK_P;
    wire [13:0] DAC_DATA_N;
    wire [13:0] DAC_DATA_P;
    wire [31:0] length_bw_0;
    wire [31:0] start_bw_0;
    wire [31:0] stop_bw_0;
    wire valid_0;
    
    reg clk;
    reg rst_n;
    
    initial begin
        clk = 0;
        forever #10 clk = ~clk; // Chu kỳ 20ns (50 MHz)
    end
    
    initial begin
        rst_n = 0;
        #100;
        rst_n = 1; 
    end

    // Khởi tạo Wrapper mới (Đã tháo bỏ P_0 và nối cổng mới)
    design_1_wrapper uut (
        .DAC_CLK_N(DAC_CLK_N),
        .DAC_CLK_P(DAC_CLK_P),
        .DAC_DATA_N(DAC_DATA_N),
        .DAC_DATA_P(DAC_DATA_P),
        .length_bw_0(length_bw_0),
        .start_bw_0(start_bw_0),
        .stop_bw_0(stop_bw_0),
        .valid_0(valid_0)
    );

    reg [31:0] fake_data;
    reg fake_valid;
    
    // TẠO DỮ LIỆU BPSK GIẢ LẬP
    initial begin
        fake_data = 0;
        fake_valid = 0;
        #200; 
        forever begin
            @(posedge clk); fake_data = 32'h00000001; fake_valid = 1;
            @(posedge clk); fake_valid = 0; 
            #5000;
            @(posedge clk); fake_data = 32'h00000000; fake_valid = 1;
            @(posedge clk); fake_valid = 0;
            #5000;
        end
    end

    // ÉP TÍN HIỆU ĐỂ TEST
    initial begin
        force uut.design_1_i.processing_system7_0.FCLK_CLK0 = clk;
        force uut.design_1_i.rst_ps7_0_50M_peripheral_aresetn = rst_n;
        
        force uut.design_1_i.bpsk_mapper_0.s_axis_tdata = fake_data;
        force uut.design_1_i.bpsk_mapper_0.s_axis_tvalid = fake_valid;
        
        // ========= TEST MẠCH QUÉT TẦN SỐ (BỎ QUA ZYNQ) =========
        // Bơm các tham số dải tần vào thanh ghi (Ví dụ: quét từ 100 đến 200)
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg1 = 32'd100; // Tần số tâm ban đầu
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg2 = 32'd100; // Start
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg3 = 32'd200; // Stop
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg4 = 32'd20;  // Length
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg5 = 32'd10;  // Bước nhảy (Step)
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg6 = 32'd9;   // Số bước nhảy
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg7 = 32'd50;  // Thời gian dừng (50 chu kỳ)

        // Bật điện (Enable = 1, Start = 0)
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg0 = 32'b01; 
        
        #1000;
        
        // Bóp cò (Bắn xung Start lên 1) -> FSM sẽ tự động gom thanh ghi nạp vào BRAM
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg0 = 32'b11; 
        
        #40;
        
        // Nhả cò (Start về 0)
        force uut.design_1_i.freq_sweeper_top_0.inst.ctr_inst.slv_reg0 = 32'b01; 
    end

endmodule
