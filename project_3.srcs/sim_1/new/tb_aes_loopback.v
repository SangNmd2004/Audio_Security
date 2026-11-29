`timescale 1ns / 1ps

module tb_aes_loopback();

    reg aclk;
    reg aresetn;

    // AXI-Lite for TX
    reg [5:0] tx_awaddr;
    reg tx_awvalid;
    wire tx_awready;
    reg [31:0] tx_wdata;
    reg tx_wvalid;
    wire tx_wready;
    wire [1:0] tx_bresp;
    wire tx_bvalid;
    reg tx_bready;

    // AXI-Lite for RX
    reg [5:0] rx_awaddr;
    reg rx_awvalid;
    wire rx_awready;
    reg [31:0] rx_wdata;
    reg rx_wvalid;
    wire rx_wready;
    wire [1:0] rx_bresp;
    wire rx_bvalid;
    reg rx_bready;

    // AXI-Stream for TX In
    reg [31:0] tx_s_tdata;
    reg tx_s_tvalid;
    wire tx_s_tready;

    // AXI-Stream TX to RX
    wire [31:0] link_tdata;
    wire link_tvalid;
    wire link_tready;
    wire link_tlast;

    // AXI-Stream for RX Out
    wire [31:0] rx_m_tdata;
    wire rx_m_tvalid;
    reg rx_m_tready;

    // Hop signals
    wire [5:0] hop_index;
    wire hop_valid;

    // Instantiate TX
    aes_ccm_stream_wrapper tx_inst (
        .aclk(aclk),
        .aresetn(aresetn),
        .s_axi_lite_awaddr(tx_awaddr),
        .s_axi_lite_awvalid(tx_awvalid),
        .s_axi_lite_awready(tx_awready),
        .s_axi_lite_wdata(tx_wdata),
        .s_axi_lite_wvalid(tx_wvalid),
        .s_axi_lite_wready(tx_wready),
        .s_axi_lite_bresp(tx_bresp),
        .s_axi_lite_bvalid(tx_bvalid),
        .s_axi_lite_bready(tx_bready),
        
        .s_axis_tdata(tx_s_tdata),
        .s_axis_tvalid(tx_s_tvalid),
        .s_axis_tready(tx_s_tready),
        
        .m_axis_tdata(link_tdata),
        .m_axis_tvalid(link_tvalid),
        .m_axis_tready(link_tready),
        .m_axis_tlast(link_tlast),
        
        .hop_index(hop_index),
        .hop_valid(hop_valid)
    );

    // Instantiate RX
    loopback_rx_wrapper rx_inst (
        .aclk(aclk),
        .aresetn(aresetn),
        .s_axi_lite_awaddr(rx_awaddr),
        .s_axi_lite_awvalid(rx_awvalid),
        .s_axi_lite_awready(rx_awready),
        .s_axi_lite_wdata(rx_wdata),
        .s_axi_lite_wvalid(rx_wvalid),
        .s_axi_lite_wready(rx_wready),
        .s_axi_lite_bresp(rx_bresp),
        .s_axi_lite_bvalid(rx_bvalid),
        .s_axi_lite_bready(rx_bready),
        
        .s_axis_tdata(link_tdata),
        .s_axis_tvalid(link_tvalid),
        .s_axis_tready(link_tready),
        .s_axis_tlast(link_tlast),
        
        .m_axis_tdata(rx_m_tdata),
        .m_axis_tvalid(rx_m_tvalid),
        .m_axis_tready(rx_m_tready)
    );

    // Clock generation
    always #25 aclk = ~aclk; // 20MHz

    task write_tx_axi(input [5:0] addr, input [31:0] data);
        begin
            @(posedge aclk);
            tx_awaddr <= addr;
            tx_wdata <= data;
            tx_awvalid <= 1;
            tx_wvalid <= 1;
            tx_bready <= 1;
            
            while (!(tx_awready && tx_wready)) @(posedge aclk);
            
            tx_awvalid <= 0;
            tx_wvalid <= 0;
            
            while (!tx_bvalid) @(posedge aclk);
            
            tx_bready <= 0;
        end
    endtask

    task write_rx_axi(input [5:0] addr, input [31:0] data);
        begin
            @(posedge aclk);
            rx_awaddr <= addr;
            rx_wdata <= data;
            rx_awvalid <= 1;
            rx_wvalid <= 1;
            rx_bready <= 1;
            
            while (!(rx_awready && rx_wready)) @(posedge aclk);
            
            rx_awvalid <= 0;
            rx_wvalid <= 0;
            
            while (!rx_bvalid) @(posedge aclk);
            
            rx_bready <= 0;
        end
    endtask

    integer i;
    reg [127:0] expected_packed_data;
    reg [127:0] received_packed_data;

    initial begin
        aclk = 0;
        aresetn = 0;
        tx_awvalid = 0; tx_wvalid = 0; tx_bready = 0;
        rx_awvalid = 0; rx_wvalid = 0; rx_bready = 0;
        tx_s_tvalid = 0; tx_s_tdata = 0;
        rx_m_tready = 1;
        
        #100;
        aresetn = 1;
        #100;
        
        $display("[%0t] === STARTING AXI-LITE CONFIGURATION ===", $time);
        // Write pending key to TX (0x10 to 0x1C)
        write_tx_axi(6'h10, 32'h00010203);
        write_tx_axi(6'h14, 32'h04050607);
        write_tx_axi(6'h18, 32'h08090A0B);
        write_tx_axi(6'h1C, 32'h0C0D0E0F);
        
        // Write pending key to RX (0x10 to 0x1C)
        write_rx_axi(6'h10, 32'h00010203);
        write_rx_axi(6'h14, 32'h04050607);
        write_rx_axi(6'h18, 32'h08090A0B);
        write_rx_axi(6'h1C, 32'h0C0D0E0F);
        
        // Trigger epoch switch in TX (write 1 to bit 0 of control reg 0x20)
        write_tx_axi(6'h20, 32'h00000001);
        
        $display("[%0t] === STARTING DATA TRANSMISSION ===", $time);
        // Send 32 beats of 4-bit data to TX
        expected_packed_data = 0;
        for (i = 0; i < 32; i = i + 1) begin
            tx_s_tvalid <= 1;
            tx_s_tdata <= i & 4'hF;
            
            @(posedge aclk);
            
            // Wait for tready if it's not ready
            while (!tx_s_tready) @(posedge aclk);
            
            // Reconstruct the expected 128-bit word (shifted in)
            expected_packed_data = {expected_packed_data[123:0], i[3:0]};
        end
        @(posedge aclk);
        tx_s_tvalid <= 0;
        
        $display("[%0t] TX Input Data Packed (Expected): %h", $time, expected_packed_data);
        
        // Now wait for the output from RX
        received_packed_data = 0;
        for (i = 0; i < 32; i = i + 1) begin
            @(posedge aclk);
            while (!rx_m_tvalid) @(posedge aclk);
            // RX outputs 32-bit sign-extended words. We extract the lowest 4 bits 
            // and pack them to reconstruct the original 128-bit ADPCM block.
            received_packed_data = {received_packed_data[123:0], rx_m_tdata[3:0]};
        end
        
        $display("[%0t] RX Output Data Packed (Received): %h", $time, received_packed_data);
        
        if (expected_packed_data == received_packed_data) begin
            $display("[%0t] === TEST PASS: TX AND RX DATA MATCH! ===", $time);
        end else begin
            $display("[%0t] === TEST FAIL: DATA MISMATCH! ===", $time);
        end
        
        // Wait a bit to see if hop generation continues
        #5000;
        $finish;
    end

    // Monitor Link
    always @(posedge aclk) begin
        if (link_tvalid && link_tready) begin
            $display("[%0t] LINK TRANSFER: %h (Last: %b)", $time, link_tdata, link_tlast);
        end
    end

    // Monitor RX output
    always @(posedge aclk) begin
        if (rx_m_tvalid && rx_m_tready) begin
            $display("[%0t] RX OUTPUT WORD: %h", $time, rx_m_tdata);
        end
    end

    // Monitor Hop
    always @(posedge aclk) begin
        if (hop_valid) begin
            $display("[%0t] TX HOP GENERATED: Index = %d", $time, hop_index);
        end
    end

endmodule
