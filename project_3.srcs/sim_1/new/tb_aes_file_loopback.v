`timescale 1ns / 1ps

module tb_aes_file_loopback();
    reg aclk;
    reg aresetn;

    // AXI-Lite for TX AES
    reg [5:0] tx_awaddr; reg tx_awvalid; wire tx_awready;
    reg [31:0] tx_wdata; reg tx_wvalid; wire tx_wready;
    wire [1:0] tx_bresp; wire tx_bvalid; reg tx_bready;

    // AXI-Lite for RX AES
    reg [5:0] rx_awaddr; reg rx_awvalid; wire rx_awready;
    reg [31:0] rx_wdata; reg rx_wvalid; wire rx_wready;
    wire [1:0] rx_bresp; wire rx_bvalid; reg rx_bready;

    // AXI-Stream for ADPCM Encoder In (File)
    reg [31:0] enc_in_tdata;
    reg enc_in_tvalid;
    wire enc_in_tready;

    // AXI-Stream for ADPCM Enc -> TX AES
    wire [31:0] enc_out_tdata;
    wire enc_out_tvalid;
    wire enc_out_tready;
    wire enc_out_tlast;

    // AXI-Stream TX AES -> RX AES
    wire [31:0] link_tdata;
    wire link_tvalid;
    wire link_tready;
    wire link_tlast;

    // AXI-Stream RX AES -> ADPCM Dec
    wire [31:0] dec_in_tdata;
    wire dec_in_tvalid;
    wire dec_in_tready;

    // AXI-Stream ADPCM Dec -> FIR
    wire [31:0] dec_out_tdata;
    wire dec_out_tvalid;
    wire dec_out_tready;

    // AXI-Stream FIR -> File Out
    wire [31:0] fir_out_tdata;
    wire fir_out_tvalid;
    reg  fir_out_tready;
    wire fir_out_tlast;

    wire [5:0] hop_index;
    wire hop_valid;

    // ADPCM ENCODER
    ADPCMEnco_ip adpcm_enc (
        .IPCORE_CLK(aclk),
        .IPCORE_RESETN(aresetn),
        .AXI4_Stream_Slave_TDATA(enc_in_tdata),
        .AXI4_Stream_Slave_TVALID(enc_in_tvalid),
        .AXI4_Stream_Slave_TREADY(enc_in_tready),
        .AXI4_Stream_Master_TDATA(enc_out_tdata),
        .AXI4_Stream_Master_TVALID(enc_out_tvalid),
        .AXI4_Stream_Master_TREADY(enc_out_tready),
        .AXI4_Stream_Master_TLAST(enc_out_tlast),
        // Dummy AXI-Lite (Tied off)
        .AXI4_Lite_ACLK(aclk), .AXI4_Lite_ARESETN(aresetn),
        .AXI4_Lite_AWADDR(16'd0), .AXI4_Lite_AWVALID(1'b0), .AXI4_Lite_WDATA(32'd0),
        .AXI4_Lite_WSTRB(4'd0), .AXI4_Lite_WVALID(1'b0), .AXI4_Lite_BREADY(1'b1),
        .AXI4_Lite_ARADDR(16'd0), .AXI4_Lite_ARVALID(1'b0), .AXI4_Lite_RREADY(1'b1)
    );

    // TX AES WRAPPER
    aes_ccm_stream_wrapper tx_inst (
        .aclk(aclk), .aresetn(aresetn),
        .s_axi_lite_awaddr(tx_awaddr), .s_axi_lite_awvalid(tx_awvalid), .s_axi_lite_awready(tx_awready),
        .s_axi_lite_wdata(tx_wdata), .s_axi_lite_wvalid(tx_wvalid), .s_axi_lite_wready(tx_wready),
        .s_axi_lite_bresp(tx_bresp), .s_axi_lite_bvalid(tx_bvalid), .s_axi_lite_bready(tx_bready),
        .s_axis_tdata(enc_out_tdata), .s_axis_tvalid(enc_out_tvalid), .s_axis_tready(enc_out_tready),
        .m_axis_tdata(link_tdata), .m_axis_tvalid(link_tvalid), .m_axis_tready(link_tready), .m_axis_tlast(link_tlast),
        .hop_index(hop_index), .hop_valid(hop_valid)
    );

    // RX AES WRAPPER
    loopback_rx_wrapper rx_inst (
        .aclk(aclk), .aresetn(aresetn),
        .s_axi_lite_awaddr(rx_awaddr), .s_axi_lite_awvalid(rx_awvalid), .s_axi_lite_awready(rx_awready),
        .s_axi_lite_wdata(rx_wdata), .s_axi_lite_wvalid(rx_wvalid), .s_axi_lite_wready(rx_wready),
        .s_axi_lite_bresp(rx_bresp), .s_axi_lite_bvalid(rx_bvalid), .s_axi_lite_bready(rx_bready),
        .s_axis_tdata(link_tdata), .s_axis_tvalid(link_tvalid), .s_axis_tready(link_tready),
        .m_axis_tdata(dec_in_tdata), .m_axis_tvalid(dec_in_tvalid), .m_axis_tready(dec_in_tready)
    );

    // ADPCM DECODER
    ADPCMDeco_ip adpcm_dec (
        .IPCORE_CLK(aclk),
        .IPCORE_RESETN(aresetn),
        .AXI4_Stream_Slave_TDATA(dec_in_tdata),
        .AXI4_Stream_Slave_TVALID(dec_in_tvalid),
        .AXI4_Stream_Slave_TREADY(dec_in_tready),
        .AXI4_Stream_Master_TDATA(dec_out_tdata),
        .AXI4_Stream_Master_TVALID(dec_out_tvalid),
        .AXI4_Stream_Master_TREADY(dec_out_tready),
        // Dummy AXI-Lite (Tied off)
        .AXI4_Lite_ACLK(aclk), .AXI4_Lite_ARESETN(aresetn),
        .AXI4_Lite_AWADDR(16'd0), .AXI4_Lite_AWVALID(1'b0), .AXI4_Lite_WDATA(32'd0),
        .AXI4_Lite_WSTRB(4'd0), .AXI4_Lite_WVALID(1'b0), .AXI4_Lite_BREADY(1'b1),
        .AXI4_Lite_ARADDR(16'd0), .AXI4_Lite_ARVALID(1'b0), .AXI4_Lite_RREADY(1'b1)
    );

    // BỎ QUA KHỐI FIR ĐỂ CHẠY SIMULATION NHANH CHÓNG!
    // Bạn nhớ nhấp đúp vào khối FIR trong Block Design, dán hệ số mới, 
    // và chọn Output Mode là Truncate_LSBs, Output Width = 32 nhé!
    /*
    design_1_fir_compiler_1_0 real_fir_inst (
        .aclk(aclk),
        .s_axis_data_tvalid(dec_out_tvalid),
        .s_axis_data_tready(dec_out_tready),
        .s_axis_data_tdata(dec_out_tdata),
        .m_axis_data_tvalid(fir_out_tvalid),
        .m_axis_data_tready(fir_out_tready),
        .m_axis_data_tdata(fir_out_tdata)
    );
    */
    assign dec_out_tready = 1'b1; // Luôn sẵn sàng nhận dữ liệu từ ADPCM
    assign fir_out_tlast = 1'b0;

    always #25 aclk = ~aclk; // 20MHz

    task write_tx_axi(input [5:0] addr, input [31:0] data);
        begin
            @(posedge aclk);
            tx_awaddr <= addr; tx_wdata <= data;
            tx_awvalid <= 1; tx_wvalid <= 1; tx_bready <= 1;
            while (!(tx_awready && tx_wready)) @(posedge aclk);
            tx_awvalid <= 0; tx_wvalid <= 0;
            while (!tx_bvalid) @(posedge aclk);
            tx_bready <= 0;
        end
    endtask

    task write_rx_axi(input [5:0] addr, input [31:0] data);
        begin
            @(posedge aclk);
            rx_awaddr <= addr; rx_wdata <= data;
            rx_awvalid <= 1; rx_wvalid <= 1; rx_bready <= 1;
            while (!(rx_awready && rx_wready)) @(posedge aclk);
            rx_awvalid <= 0; rx_wvalid <= 0;
            while (!rx_bvalid) @(posedge aclk);
            rx_bready <= 0;
        end
    endtask

    integer file_in;
    integer file_out;
    integer scan_res;
    reg [31:0] hex_data;
    integer sample_count;

    initial begin
        aclk = 0; aresetn = 0;
        tx_awvalid = 0; tx_wvalid = 0; tx_bready = 0;
        rx_awvalid = 0; rx_wvalid = 0; rx_bready = 0;
        enc_in_tvalid = 0; enc_in_tdata = 0;
        fir_out_tready = 1;
        sample_count = 0;
        
        file_in = $fopen("D:/DownloadD/input_hex.txt", "r");
        if (file_in == 0) begin
            $display("ERROR: Khong the mo file input_hex.txt");
            $finish;
        end
        
        file_out = $fopen("D:/DownloadD/output_hex.txt", "w");
        if (file_out == 0) begin
            $display("ERROR: Khong the mo file output_hex.txt");
            $finish;
        end

        #100; aresetn = 1; #100;
        
        $display("[%0t] === CAU HINH KHOA AES ===", $time);
        write_tx_axi(6'h10, 32'h00010203);
        write_tx_axi(6'h14, 32'h04050607);
        write_tx_axi(6'h18, 32'h08090A0B);
        write_tx_axi(6'h1C, 32'h0C0D0E0F);
        
        write_rx_axi(6'h10, 32'h00010203);
        write_rx_axi(6'h14, 32'h04050607);
        write_rx_axi(6'h18, 32'h08090A0B);
        write_rx_axi(6'h1C, 32'h0C0D0E0F);
        
        write_tx_axi(6'h20, 32'h00000001); // Epoch = 1
        
        $display("[%0t] === BAT DAU DOC FILE VA TRUYEN DU LIEU ===", $time);
        while (!$feof(file_in)) begin
            scan_res = $fscanf(file_in, "%h", hex_data);
            if (scan_res == 1) begin
                enc_in_tvalid <= 1;
                // Truyền trực tiếp hex_data (Dữ liệu đã được dịch << 5 sẵn trong file input_hex.txt)
                enc_in_tdata <= hex_data;
                @(posedge aclk);
                while (!enc_in_tready) @(posedge aclk);
            end else begin
                scan_res = $fgetc(file_in);
            end
        end
        enc_in_tvalid <= 0;
        $display("[%0t] === DA DOC HET FILE INPUT ===", $time);
        
        // Wait for all data to flush out
        #50000;
        $display("[%0t] === DONG FILE VA KET THUC ===", $time);
        $fclose(file_in);
        $fclose(file_out);
        $display("Tong so mau nhan duoc: %d", sample_count);
        $finish;
    end

    // Monitor RX output (Output from ADPCM Dec, Bypassing FIR)
    always @(posedge aclk) begin
        if (dec_out_tvalid && dec_out_tready) begin
            // Đã bỏ qua FIR nên ta ghi trực tiếp dữ liệu từ ADPCMDeco.
            // Dữ liệu này đã mang sẵn phép dịch << 5 (chuẩn của ADPCM), giống hệt input_hex.txt.
            $fwrite(file_out, "%08x\n", dec_out_tdata);
            sample_count = sample_count + 1;
            if (sample_count % 1000 == 0) $display("Da nhan %d mau...", sample_count);
        end
    end

    integer err_cnt = 0;
    // Monitor AES I/O (4-bit ADPCM symbols)
    always @(posedge aclk) begin
        if (enc_out_tvalid && enc_out_tready) begin
            $display("[%0t] AES_EN IN: %h", $time, enc_out_tdata[3:0]);
        end
        if (dec_in_tvalid && dec_in_tready) begin
            $display("[%0t] AES_DE OUT: %h", $time, dec_in_tdata[3:0]);
        end
    end

endmodule
