`timescale 1ns / 1ps

module tb_prf_hopper;

    reg aclk;
    reg aresetn;
    
    // Khai báo các tín hiệu xuất từ aes_ccm_stream_wrapper
    wire [5:0] hop_index;
    wire       hop_valid;
    
    // Khai báo các tín hiệu xuất từ prf_hopper_top
    wire [31:0] center_bw;
    wire [31:0] start_bw;
    wire [31:0] stop_bw;
    wire [31:0] length_bw;
    wire        valid;
    
    // --- Clock Generation ---
    // aclk: Clock 20MHz cho Baseband (AES)
    always #25 aclk = ~aclk; // Chu kỳ 50ns
    
    // S_AXI_ACLK: Clock 200MHz cho RF (DDS)
    reg S_AXI_ACLK;
    always #2.5 S_AXI_ACLK = ~S_AXI_ACLK; // Chu kỳ 5ns
    
    // --- Các tín hiệu giả lập ---
    reg [5:0]  tx_awaddr;
    reg        tx_awvalid;
    reg [31:0] tx_wdata;
    reg        tx_wvalid;
    
    reg [5:0]  hp_awaddr;
    reg        hp_awvalid;
    reg [31:0] hp_wdata;
    reg [3:0]  hp_wstrb;
    reg        hp_wvalid;
    
    reg        tx_tvalid;
    wire       tx_tready;
    
    // Khởi tạo các tín hiệu
    initial begin
        aclk = 0;
        S_AXI_ACLK = 0;
        aresetn = 0;
        tx_awaddr = 0;
        tx_awvalid = 0;
        tx_wdata = 0;
        tx_wvalid = 0;
        hp_awaddr = 0;
        hp_awvalid = 0;
        hp_wdata = 0;
        hp_wstrb = 0;
        hp_wvalid = 0;
        tx_tvalid = 0;
        
        #100;
        aresetn = 1;
    end
    
    // =========================================================================
    // 1. MODULE AES TX WRAPPER (Tạo kênh PRF Hop)
    // =========================================================================
    // Rút ngắn HOP_TIMER_MAX xuống 50 cycles để mô phỏng 10,000 hops nhanh chóng
    // 10,000 hops * 50 = 500,000 cycles = 25ms.
    aes_ccm_stream_wrapper #(
        .HOP_TIMER_MAX(50)
    ) u_aes_tx (
        .aclk(aclk),
        .aresetn(aresetn),
        
        // AXI-Lite Slave
        .s_axi_lite_awaddr(tx_awaddr),
        .s_axi_lite_awvalid(tx_awvalid),
        .s_axi_lite_wdata(tx_wdata),
        .s_axi_lite_wvalid(tx_wvalid),
        .s_axi_lite_bready(1'b1),
        
        // AXI-Stream Input (Gắn bằng 0 vì ta không mã hóa Audio trong bài test này)
        .s_axis_tdata(32'h0),
        .s_axis_tvalid(tx_tvalid),
        .s_axis_tready(tx_tready),
        
        // AXI-Stream Output (Bỏ trống)
        .m_axis_tready(1'b1),
        
        // Tín hiệu lấy ra cho prf_hopper_top
        .hop_index(hop_index),
        .hop_valid(hop_valid)
    );
    
    // =========================================================================
    // 2. MODULE PRF HOPPER TOP
    // =========================================================================
    prf_hopper_top u_prf_hopper (
        .S_AXI_ACLK(S_AXI_ACLK), // 200MHz
        .S_AXI_ARESETN(aresetn),
        
        // AXI-Lite
        .S_AXI_AWADDR(hp_awaddr),
        .S_AXI_AWVALID(hp_awvalid),
        .S_AXI_WDATA(hp_wdata),
        .S_AXI_WSTRB(hp_wstrb),
        .S_AXI_WVALID(hp_wvalid),
        .S_AXI_BREADY(1'b1),
        .S_AXI_ARADDR(6'h0),
        .S_AXI_ARVALID(1'b0),
        .S_AXI_RREADY(1'b1),
        
        // Giao tiếp
        .hop_index(hop_index),
        .hop_valid(hop_valid),
        
        // Sweep Outputs
        .center_bw(center_bw),
        .start_bw(start_bw),
        .stop_bw(stop_bw),
        .length_bw(length_bw),
        .valid(valid)
    );
    
    // =========================================================================
    // 3. TASK CẤU HÌNH AXI-LITE
    // =========================================================================
    task write_tx_axi(input [5:0] addr, input [31:0] data);
        reg aw_done;
        reg w_done;
        begin
            @(posedge aclk);
            tx_awaddr <= addr;
            tx_wdata <= data;
            tx_awvalid <= 1;
            tx_wvalid <= 1;
            
            aw_done = 0;
            w_done = 0;
            
            while (!aw_done || !w_done) begin
                @(posedge aclk);
                if (u_aes_tx.s_axi_lite_awready) begin
                    tx_awvalid <= 0;
                    aw_done = 1;
                end
                if (u_aes_tx.s_axi_lite_wready) begin
                    tx_wvalid <= 0;
                    w_done = 1;
                end
            end
            
            while (!u_aes_tx.s_axi_lite_bvalid) @(posedge aclk);
        end
    endtask

    task write_hopper_axi(input [5:0] addr, input [31:0] data);
        reg aw_done;
        reg w_done;
        begin
            @(posedge S_AXI_ACLK);
            hp_awaddr <= addr;
            hp_wdata <= data;
            hp_awvalid <= 1;
            hp_wstrb <= 4'hF;
            hp_wvalid <= 1;
            
            aw_done = 0;
            w_done = 0;
            
            while (!aw_done || !w_done) begin
                @(posedge S_AXI_ACLK);
                if (u_prf_hopper.S_AXI_AWREADY) begin
                    hp_awvalid <= 0;
                    aw_done = 1;
                end
                if (u_prf_hopper.S_AXI_WREADY) begin
                    hp_wvalid <= 0;
                    w_done = 1;
                end
            end
            
            while (!u_prf_hopper.S_AXI_BVALID) @(posedge S_AXI_ACLK);
        end
    endtask

    // =========================================================================
    // 4. KỊCH BẢN KIỂM THỬ VÀ GHI FILE LOG 10,000 HOPS
    // =========================================================================
    integer log_file;
    integer hop_count = 0;
    
    initial begin
        log_file = $fopen("fpga_hops.txt", "w");
        
        // Đợi Reset
        wait (aresetn == 1);
        #100;
        
        $display("[%0t] === CONFIGURING AES HOPPER KEY ===", $time);
        
        // 1. Nạp khóa Test cho Hopper (Ví dụ khóa là 0x00...00)
        // Key này sẽ dùng làm k_hop
        $display("[%0t] Writing TX AXI 10...", $time);
        write_tx_axi(6'h10, 32'h00000000);
        $display("[%0t] Writing TX AXI 14...", $time);
        write_tx_axi(6'h14, 32'h00000000);
        $display("[%0t] Writing TX AXI 18...", $time);
        write_tx_axi(6'h18, 32'h00000000);
        $display("[%0t] Writing TX AXI 1C...", $time);
        write_tx_axi(6'h1C, 32'h00000000);
        
        // 2. Kích hoạt Epoch 1 để Hopper bắt đầu dùng Khóa này
        $display("[%0t] Writing TX AXI 20 (Epoch)...", $time);
        write_tx_axi(6'h20, 32'h00000001); // Epoch = 1
        
        // Gửi 1 Frame (32 mẫu) để kích hoạt Rekey (Đổi Epoch ở ranh giới Frame)
        $display("[%0t] Sending dummy Audio frame to trigger Rekey...", $time);
        for (integer k = 0; k < 32; k = k + 1) begin
            tx_tvalid <= 1;
            @(posedge aclk);
            while (!tx_tready) @(posedge aclk);
        end
        tx_tvalid <= 0;
        @(posedge aclk);
        
        $display("[%0t] === CONFIGURING PRF HOPPER TOP ===", $time);
        // Cấu hình PRF Hopper: Start Freq = 10 MHz, Step = 1 MHz
        $display("[%0t] Writing Hopper AXI 00...", $time);
        write_hopper_axi(6'h00, 32'd1); // Enable
        $display("[%0t] Writing Hopper AXI 04...", $time);
        write_hopper_axi(6'h04, 32'd1); // Start Trig
        $display("[%0t] Writing Hopper AXI 14...", $time);
        write_hopper_axi(6'h14, 32'd10000000); // Start Freq
        $display("[%0t] Writing Hopper AXI 18...", $time);
        write_hopper_axi(6'h18, 32'd1000000);  // Step
        
        $display("[%0t] === GATHERING 10,000 HOPS ===", $time);
    end
    
    // Theo dõi đầu ra `valid` và `center_bw` của prf_hopper_top (Miền 200MHz)
    always @(posedge S_AXI_ACLK) begin
        if (valid) begin
            $fdisplay(log_file, "%d", hop_index); // In chỉ số kênh vào file
            hop_count = hop_count + 1;
            
            if (hop_count % 1000 == 0) begin
                $display("[%0t] Collected %d hops...", $time, hop_count);
            end
            
            if (hop_count == 10000) begin
                $display("[%0t] === FINISHED GATHERING 10,000 HOPS ===", $time);
                $fclose(log_file);
                $finish;
            end
        end
    end
    
endmodule
