`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 08:06:22 PM
// Design Name: 
// Module Name: tb_object_tracker_controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_object_tracker_controller();
parameter clk_period = 10;
parameter C_S_AXI_DATA_WIDTH = 32;
parameter C_S_AXI_ADDR_WIDTH = 6;

reg S_AXI_ACLK;
reg S_AXI_ARESETN;
reg [C_S_AXI_ADDR_WIDTH-1:0] S_AXI_AWADDR;
reg [2:0] S_AXI_AWPROT;
reg S_AXI_AWVALID;
wire S_AXI_AWREADY;
reg [C_S_AXI_DATA_WIDTH-1:0] S_AXI_WDATA;
reg [(C_S_AXI_DATA_WIDTH/8)-1:0] S_AXI_WSTRB;
reg S_AXI_WVALID;
wire S_AXI_WREADY;
wire [1:0] S_AXI_BRESP;
wire S_AXI_BVALID;
reg S_AXI_BREADY;
reg [C_S_AXI_ADDR_WIDTH-1:0] S_AXI_ARADDR;
reg [2:0] S_AXI_ARPROT;
reg S_AXI_ARVALID;
wire S_AXI_ARREADY;
wire [C_S_AXI_DATA_WIDTH-1:0] S_AXI_RDATA;
wire [1:0] S_AXI_RRESP;
wire S_AXI_RVALID;
reg S_AXI_RREADY;

integer error_count = 0;
integer check_count = 0;
integer apply_count = 0;
integer snapshot_count = 0;
reg previous_apply = 1'b0;
reg previous_snapshot = 1'b0;
reg [C_S_AXI_DATA_WIDTH-1:0] read_data;

object_tracker_controller_v1_0_S00_AXI #(
    .C_S_AXI_DATA_WIDTH(C_S_AXI_DATA_WIDTH),
    .C_S_AXI_ADDR_WIDTH(C_S_AXI_ADDR_WIDTH)
) uut (
    .S_AXI_ACLK(S_AXI_ACLK),
    .S_AXI_ARESETN(S_AXI_ARESETN),
    .S_AXI_AWADDR(S_AXI_AWADDR),
    .S_AXI_AWPROT(S_AXI_AWPROT),
    .S_AXI_AWVALID(S_AXI_AWVALID),
    .S_AXI_AWREADY(S_AXI_AWREADY),
    .S_AXI_WDATA(S_AXI_WDATA),
    .S_AXI_WSTRB(S_AXI_WSTRB),
    .S_AXI_WVALID(S_AXI_WVALID),
    .S_AXI_WREADY(S_AXI_WREADY),
    .S_AXI_BRESP(S_AXI_BRESP),
    .S_AXI_BVALID(S_AXI_BVALID),
    .S_AXI_BREADY(S_AXI_BREADY),
    .S_AXI_ARADDR(S_AXI_ARADDR),
    .S_AXI_ARPROT(S_AXI_ARPROT),
    .S_AXI_ARVALID(S_AXI_ARVALID),
    .S_AXI_ARREADY(S_AXI_ARREADY),
    .S_AXI_RDATA(S_AXI_RDATA),
    .S_AXI_RRESP(S_AXI_RRESP),
    .S_AXI_RVALID(S_AXI_RVALID),
    .S_AXI_RREADY(S_AXI_RREADY)
);

// AXI-domain unit test only: CDC status and snapshot wires are forced.
// The DUT must contain the read-address fix: no ARREADY while RVALID is high.
// Keep the actual video and CDC modules out of this unit test.

// Clock generation
initial begin
    S_AXI_ACLK = 1'b0;
    forever #(clk_period / 2) S_AXI_ACLK = ~S_AXI_ACLK;
end

// Watchdog: fail visibly instead of hanging if a handshake never completes.
initial begin
    #100000;
    $error("Simulation timeout: AXI transaction did not complete. Checks=%0d Errors=%0d", check_count, error_count);
    $finish;
end

// Count command pulses at rising edges (before the DUT's NBA updates).
// The stimulus checks these counters on falling edges after each write.
always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
        apply_count = 0;
        snapshot_count = 0;
        previous_apply = 1'b0;
        previous_snapshot = 1'b0;
    end
    else begin
        if (uut.apply_config === 1'b1) apply_count = apply_count + 1;
        if (uut.capture_snapshot === 1'b1) snapshot_count = snapshot_count + 1;
        if ((previous_apply && uut.apply_config) ||
            (previous_snapshot && uut.capture_snapshot)) begin
            $error("Command pulse remained asserted for more than one AXI clock cycle");
            error_count = error_count + 1;
        end
        if (((uut.apply_config !== 1'b0) && (uut.apply_config !== 1'b1)) ||
            ((uut.capture_snapshot !== 1'b0) && (uut.capture_snapshot !== 1'b1))) begin
            $error("Command signal contains X or Z");
            error_count = error_count + 1;
        end
        previous_apply = uut.apply_config;
        previous_snapshot = uut.capture_snapshot;
    end
end

task check;
    input [8*128-1:0] label_text;
    input condition;
    begin
        check_count = check_count + 1;
        if (condition !== 1'b1) begin
            $error("%0s Failed", label_text);
            error_count = error_count + 1;
        end
        else $display("%0s Passed", label_text);
    end
endtask

// Write address and data may arrive at different times.
// Each VALID is held until its own rising-edge handshake.
// delay_aw and delay_w are measured in AXI cycles from the first falling edge.
task axi_write_delayed;
    input [C_S_AXI_ADDR_WIDTH-1:0] addr;
    input [C_S_AXI_DATA_WIDTH-1:0] data;
    input [(C_S_AXI_DATA_WIDTH/8)-1:0] strb;
    input integer delay_aw;
    input integer delay_w;
    integer cycle;
    reg aw_done;
    reg w_done;
    begin
        @(negedge S_AXI_ACLK);
        S_AXI_AWADDR = addr;
        S_AXI_WDATA = data;
        S_AXI_WSTRB = strb;
        S_AXI_BREADY = 1'b1;
        aw_done = 1'b0;
        w_done = 1'b0;
        cycle = 0;
        while (!(aw_done && w_done)) begin
            S_AXI_AWVALID = !aw_done && (cycle >= delay_aw);
            S_AXI_WVALID = !w_done && (cycle >= delay_w);
            @(posedge S_AXI_ACLK);
            if ((S_AXI_AWVALID && S_AXI_AWREADY) === 1'b1) aw_done = 1'b1;
            if ((S_AXI_WVALID && S_AXI_WREADY) === 1'b1) w_done = 1'b1;
            @(negedge S_AXI_ACLK);
            cycle = cycle + 1;
        end
        S_AXI_AWVALID = 1'b0;
        S_AXI_WVALID = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_BVALID && S_AXI_BREADY) !== 1'b1)
            @(posedge S_AXI_ACLK);
        if (S_AXI_BRESP !== 2'b00) begin
            $error("AXI Write Failed: ADDR=0x%02h, WDATA=0x%08h, WSTRB=%04b, Expected BRESP=00, Actual BRESP=%02b",
                   addr, data, strb, S_AXI_BRESP);
            error_count = error_count + 1;
        end
        @(negedge S_AXI_ACLK);
        S_AXI_BREADY = 1'b0;
    end
endtask

task axi_write;
    input [C_S_AXI_ADDR_WIDTH-1:0] addr;
    input [C_S_AXI_DATA_WIDTH-1:0] data;
    input [(C_S_AXI_DATA_WIDTH/8)-1:0] strb;
    begin
        axi_write_delayed(addr, data, strb, 0, 0);
    end
endtask

task axi_read;
    input [C_S_AXI_ADDR_WIDTH-1:0] addr;
    output [C_S_AXI_DATA_WIDTH-1:0] data;
    begin
        @(negedge S_AXI_ACLK);
        S_AXI_ARADDR = addr;
        S_AXI_ARVALID = 1'b1;
        S_AXI_RREADY = 1'b1;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_ARVALID && S_AXI_ARREADY) !== 1'b1)
            @(posedge S_AXI_ACLK);
        @(negedge S_AXI_ACLK);
        S_AXI_ARVALID = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_RVALID && S_AXI_RREADY) !== 1'b1)
            @(posedge S_AXI_ACLK);
        data = S_AXI_RDATA;
        if (S_AXI_RRESP !== 2'b00) begin
            $error("AXI Read Failed: ADDR=0x%02h Expected RRESP=00 Actual RRESP=%02b", addr, S_AXI_RRESP);
            error_count = error_count + 1;
        end
        @(negedge S_AXI_ACLK);
        S_AXI_RREADY = 1'b0;
    end
endtask

// Readback helper for all register addresses.
task expect_read;
    input [8*128-1:0] label_text;
    input [5:0] addr;
    input [31:0] expected;
    begin
        axi_read(addr, read_data);
        check_count = check_count + 1;
        if (read_data !== expected) begin
            $error("%0s Failed: ADDR=0x%02h Expected=0x%08h Actual=0x%08h", label_text, addr, expected, read_data);
            error_count = error_count + 1;
        end
        else $display("%0s Passed", label_text);
    end
endtask

// Check both the bus readback and the actual control storage.
task expect_control;
    input [8*128-1:0] label_text;
    input [1:0] expected;
    begin
        axi_read(6'h00, read_data);
        check_count = check_count + 1;
        if (read_data !== {30'd0, expected} ||
            {uut.overlay_en, uut.tracker_en} !== expected) begin
            $error("%0s Failed: Expected=0x%08h Actual=0x%08h tracker_en=%b overlay_en=%b",
                   label_text, {30'd0, expected}, read_data, uut.tracker_en, uut.overlay_en);
            error_count = error_count + 1;
        end
        else $display("%0s Passed", label_text);
    end
endtask

// Check both the bus readback and the corresponding threshold registers.
task expect_threshold;
    input [8*128-1:0] label_text;
    input [5:0] addr;
    input [7:0] expected_min;
    input [7:0] expected_max;
    reg [7:0] actual_min;
    reg [7:0] actual_max;
    begin
        axi_read(addr, read_data);
        case (addr)
            6'h08: begin actual_min = uut.r_min; actual_max = uut.r_max; end
            6'h0C: begin actual_min = uut.g_min; actual_max = uut.g_max; end
            6'h10: begin actual_min = uut.b_min; actual_max = uut.b_max; end
            default: begin actual_min = 8'hxx; actual_max = 8'hxx; end
        endcase
        check_count = check_count + 1;
        if (read_data !== {16'd0, expected_max, expected_min} ||
            actual_min !== expected_min || actual_max !== expected_max) begin
            $error("%0s Failed: ADDR=0x%02h Expected=0x%08h Actual=0x%08h min=%0d max=%0d",
                   label_text, addr, {16'd0, expected_max, expected_min}, read_data, actual_min, actual_max);
            error_count = error_count + 1;
        end
        else $display("%0s Passed", label_text);
    end
endtask

// A command pulse may already have cleared by the time axi_write returns.
// Check the monitor's pulse-count deltas, not just the final signal levels.
task expect_command;
    input [8*128-1:0] label_text;
    input [31:0] data;
    input [3:0] strb;
    input integer expected_apply;
    input integer expected_snapshot;
    integer before_apply;
    integer before_snapshot;
    begin
        before_apply = apply_count;
        before_snapshot = snapshot_count;
        axi_write(6'h30, data, strb);
        repeat (3) @(negedge S_AXI_ACLK);
        axi_read(6'h30, read_data);
        check_count = check_count + 1;
        if ((apply_count-before_apply) !== expected_apply ||
            (snapshot_count-before_snapshot) !== expected_snapshot ||
            uut.apply_config !== 1'b0 || uut.capture_snapshot !== 1'b0 ||
            read_data !== 32'd0) begin
            $error("%0s Failed: WDATA=%08h WSTRB=%04b Apply pulses expected=%0d actual=%0d Snapshot pulses expected=%0d actual=%0d COMMAND readback=%08h",
                   label_text, data, strb, expected_apply, apply_count-before_apply,
                   expected_snapshot, snapshot_count-before_snapshot, read_data);
            error_count = error_count + 1;
        end
        else $display("%0s Passed", label_text);
    end
endtask

// Test a second write arriving while the first response is stalled.
// The current DUT permits only one outstanding write.
task test_write_backpressure;
    reg stall_ok;
    reg first_ok;
    reg second_ok;
    begin
        @(negedge S_AXI_ACLK);
        S_AXI_AWADDR = 6'h00;
        S_AXI_WDATA = 32'd3;
        S_AXI_WSTRB = 4'hF;
        S_AXI_AWVALID = 1'b1;
        S_AXI_WVALID = 1'b1;
        S_AXI_BREADY = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_AWREADY && S_AXI_WREADY) !== 1'b1) @(posedge S_AXI_ACLK);
        @(negedge S_AXI_ACLK);
        S_AXI_AWVALID = 1'b0;
        S_AXI_WVALID = 1'b0;
        while (S_AXI_BVALID !== 1'b1) @(negedge S_AXI_ACLK);
        // Queue a second address/data pair, without accepting the first response.
        S_AXI_WDATA = 32'd2;
        S_AXI_AWVALID = 1'b1;
        S_AXI_WVALID = 1'b1;
        stall_ok = 1'b1;
        repeat (4) begin
            @(posedge S_AXI_ACLK);
            if (S_AXI_BVALID !== 1'b1 || S_AXI_BRESP !== 2'b00 ||
                S_AXI_AWREADY !== 1'b0 || S_AXI_WREADY !== 1'b0 ||
                {uut.overlay_en, uut.tracker_en} !== 2'b11) stall_ok = 1'b0;
        end
        @(negedge S_AXI_ACLK);
        check("Test 11C: Write response backpressure and no second acceptance", stall_ok);
        S_AXI_BREADY = 1'b1;
        @(posedge S_AXI_ACLK);
        first_ok = (S_AXI_BVALID === 1'b1 && S_AXI_BRESP === 2'b00);
        // The second VALID signals remain asserted until the next handshake.
        @(posedge S_AXI_ACLK);
        while ((S_AXI_AWREADY && S_AXI_WREADY) !== 1'b1) @(posedge S_AXI_ACLK);
        @(negedge S_AXI_ACLK);
        S_AXI_AWVALID = 1'b0;
        S_AXI_WVALID = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_BVALID && S_AXI_BREADY) !== 1'b1) @(posedge S_AXI_ACLK);
        second_ok = (S_AXI_BRESP === 2'b00);
        @(negedge S_AXI_ACLK);
        S_AXI_BREADY = 1'b0;
        axi_read(6'h00, read_data);
        check("Test 11D: Both write responses and second write complete",
              first_ok && second_ok && read_data === 32'd2 &&
              {uut.overlay_en, uut.tracker_en} === 2'b10);
    end
endtask

// The second read address must not be accepted while RVALID is stalled.
// This specifically exercises the corrected axi_arready condition.
task test_read_backpressure;
    reg stall_ok;
    reg first_ok;
    reg second_ok;
    begin
        @(negedge S_AXI_ACLK);
        S_AXI_ARADDR = 6'h00;
        S_AXI_ARVALID = 1'b1;
        S_AXI_RREADY = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_ARVALID && S_AXI_ARREADY) !== 1'b1) @(posedge S_AXI_ACLK);
        @(negedge S_AXI_ACLK);
        S_AXI_ARVALID = 1'b0;
        while (S_AXI_RVALID !== 1'b1) @(negedge S_AXI_ACLK);
        // Change the address to RED_THRESHOLD while the first RDATA is pending.
        S_AXI_ARADDR = 6'h08;
        S_AXI_ARVALID = 1'b1;
        stall_ok = 1'b1;
        repeat (4) begin
            @(posedge S_AXI_ACLK);
            if (S_AXI_RVALID !== 1'b1 || S_AXI_RRESP !== 2'b00 ||
                S_AXI_RDATA !== 32'd2 || S_AXI_ARREADY !== 1'b0) stall_ok = 1'b0;
        end
        @(negedge S_AXI_ACLK);
        check("Test 11E: Read response stable and no second acceptance", stall_ok);
        S_AXI_RREADY = 1'b1;
        @(posedge S_AXI_ACLK);
        first_ok = (S_AXI_RVALID === 1'b1 && S_AXI_RRESP === 2'b00 && S_AXI_RDATA === 32'd2);
        @(posedge S_AXI_ACLK);
        while ((S_AXI_ARVALID && S_AXI_ARREADY) !== 1'b1) @(posedge S_AXI_ACLK);
        @(negedge S_AXI_ACLK);
        S_AXI_ARVALID = 1'b0;
        @(posedge S_AXI_ACLK);
        while ((S_AXI_RVALID && S_AXI_RREADY) !== 1'b1) @(posedge S_AXI_ACLK);
        second_ok = (S_AXI_RRESP === 2'b00 && S_AXI_RDATA === 32'h0000DC64);
        @(negedge S_AXI_ACLK);
        S_AXI_RREADY = 1'b0;
        check("Test 11F: Both read responses complete in order", first_ok && second_ok);
    end
endtask

initial begin
    S_AXI_ARESETN = 1'b0;
    S_AXI_AWADDR = 0;
    S_AXI_AWPROT = 0;
    S_AXI_AWVALID = 0;
    S_AXI_WDATA = 0;
    S_AXI_WSTRB = 0;
    S_AXI_WVALID = 0;
    S_AXI_BREADY = 0;
    S_AXI_ARADDR = 0;
    S_AXI_ARPROT = 0;
    S_AXI_ARVALID = 0;
    S_AXI_RREADY = 0;
    read_data = 0;
    
    // Temporary STATUS signal drivers
    force uut.object_valid = 1'b0;
    force uut.center_valid = 1'b0;
    force uut.config_busy = 1'b0;
    force uut.snapshot_busy = 1'b0;
    force uut.snapshot_valid = 1'b0;
    force uut.pixel_clk_locked = 1'b0;

    // Temporary snapshot signal drivers
    force uut.x_min = 11'd0;
    force uut.x_max = 11'd0;
    force uut.y_min = 10'd0;
    force uut.y_max = 10'd0;
    force uut.x_center = 11'd0;
    force uut.y_center = 10'd0;
    force uut.frame_count = 32'd0;
    
    repeat (5) @(posedge S_AXI_ACLK);
    @(negedge S_AXI_ACLK);
    // Test 1: Internal reset values (same checks as the original testbench).
    check("Test 1A: Control Register Reset", uut.tracker_en === 1'b0 && uut.overlay_en === 1'b0);
    check("Test 1B: RGB Threshold Registers Reset",
          uut.r_min === 8'd200 && uut.r_max === 8'd255 &&
          uut.g_min === 8'd0 && uut.g_max === 8'd50 &&
          uut.b_min === 8'd0 && uut.b_max === 8'd50);
    check("Test 1C: Command Signals Reset", uut.apply_config === 1'b0 && uut.capture_snapshot === 1'b0);
    check("Test 1D: AXI Interface Reset",
          S_AXI_AWREADY === 1'b0 && S_AXI_WREADY === 1'b0 && S_AXI_BVALID === 1'b0 &&
          S_AXI_BRESP === 2'b00 && S_AXI_ARREADY === 1'b0 && S_AXI_RVALID === 1'b0 &&
          S_AXI_RRESP === 2'b00 && S_AXI_RDATA === 32'd0 && uut.aw_en === 1'b1);
    S_AXI_ARESETN = 1'b1;
    repeat (2) @(posedge S_AXI_ACLK);
    @(negedge S_AXI_ACLK);

    // Test 2: AXI reset readback at all 16 addresses.
    expect_read("Test 2A: CONTROL Reset Readback", 6'h00, 32'h00000000);
    expect_read("Test 2B: STATUS Reset Readback", 6'h04, 32'h00000000);
    expect_read("Test 2C: RED_THRESHOLD Reset Readback", 6'h08, 32'h0000FFC8);
    expect_read("Test 2D: GREEN_THRESHOLD Reset Readback", 6'h0C, 32'h00003200);
    expect_read("Test 2E: BLUE_THRESHOLD Reset Readback", 6'h10, 32'h00003200);
    expect_read("Test 2F: X_MIN Reset Readback", 6'h14, 32'h00000000);
    expect_read("Test 2G: X_MAX Reset Readback", 6'h18, 32'h00000000);
    expect_read("Test 2H: Y_MIN Reset Readback", 6'h1C, 32'h00000000);
    expect_read("Test 2I: Y_MAX Reset Readback", 6'h20, 32'h00000000);
    expect_read("Test 2J: X_CENTER Reset Readback", 6'h24, 32'h00000000);
    expect_read("Test 2K: Y_CENTER Reset Readback", 6'h28, 32'h00000000);
    expect_read("Test 2L: FRAME_COUNT Reset Readback", 6'h2C, 32'h00000000);
    expect_read("Test 2M: COMMAND Reset Readback", 6'h30, 32'h00000000);
    expect_read("Test 2N: Reserved 0x34 Reset Readback", 6'h34, 32'h00000000);
    expect_read("Test 2O: Reserved 0x38 Reset Readback", 6'h38, 32'h00000000);
    expect_read("Test 2P: Reserved 0x3C Reset Readback", 6'h3C, 32'h00000000);

    // Test 3: CONTROL writes, byte strobes, and retention.
    // Test 3A: Enable Tracking Only
    axi_write(6'h00, 32'h00000001, 4'b1111);
    expect_control("Test 3A: Enable Tracking Only", 2'd1);
    // Test 3B: Enable Overlay Only
    axi_write(6'h00, 32'h00000002, 4'b1111);
    expect_control("Test 3B: Enable Overlay Only", 2'd2);
    // Test 3C: Enable Tracking and Overlay
    axi_write(6'h00, 32'h00000003, 4'b1111);
    expect_control("Test 3C: Enable Tracking and Overlay", 2'd3);
    // Test 3D: Disable Tracking and Overlay
    axi_write(6'h00, 32'h00000000, 4'b1111);
    expect_control("Test 3D: Disable Tracking and Overlay", 2'd0);
    // Test 3E: Reserved Bit Protection
    axi_write(6'h00, 32'hFFFFFFFF, 4'b1111);
    expect_control("Test 3E: Reserved Bit Protection", 2'd3);
    // Test 3F: Ignore Upper-Byte Writes
    axi_write(6'h00, 32'h00000000, 4'b1110);
    expect_control("Test 3F: Ignore Upper-Byte Writes", 2'd3);
    // Test 3G: Ignore Writes With No Active Byte Strobes
    axi_write(6'h00, 32'h00000000, 4'b0000);
    expect_control("Test 3G: Ignore Writes With No Active Byte Strobes", 2'd3);
    // Test 3H: Lowest-Byte Write
    axi_write(6'h00, 32'h00000001, 4'b0001);
    expect_control("Test 3H: Lowest-Byte Write", 2'd1);
    // Test 3I: CONTROL Register Retention
    repeat (10) @(posedge S_AXI_ACLK);
    expect_control("Test 3I: CONTROL Register Retention", 2'd1);

    // Test 4: RED_THRESHOLD writes, byte strobes, and retention.
    // Test 4A: Update Both Red Thresholds
    axi_write(6'h08, 32'h0000F096, 4'b1111);
    expect_threshold("Test 4A: Update Both Red Thresholds", 6'h08, 8'd150, 8'd240);
    // Test 4B: Update Minimum Red Threshold
    axi_write(6'h08, 32'h00000064, 4'b0001);
    expect_threshold("Test 4B: Update Minimum Red Threshold", 6'h08, 8'd100, 8'd240);
    // Test 4C: Update Maximum Red Threshold
    axi_write(6'h08, 32'h0000DC00, 4'b0010);
    expect_threshold("Test 4C: Update Maximum Red Threshold", 6'h08, 8'd100, 8'd220);
    // Test 4D: Ignore Reserved Upper Bytes
    axi_write(6'h08, 32'hFFFF0000, 4'b1100);
    expect_threshold("Test 4D: Ignore Reserved Upper Bytes", 6'h08, 8'd100, 8'd220);
    // Test 4E: Ignore Writes With No Active Byte Strobes
    axi_write(6'h08, 32'h00000000, 4'b0000);
    expect_threshold("Test 4E: Ignore Writes With No Active Byte Strobes", 6'h08, 8'd100, 8'd220);
    // Test 4F: Maximum Red Threshold Values and Reserved Bit Protection
    axi_write(6'h08, 32'hFFFFFFFF, 4'b1111);
    expect_threshold("Test 4F: Maximum Red Threshold Values and Reserved Bit Protection", 6'h08, 8'd255, 8'd255);
    // Test 4G: Red Threshold Register Retention
    repeat (10) @(posedge S_AXI_ACLK);
    expect_threshold("Test 4G: Red Threshold Register Retention", 6'h08, 8'd255, 8'd255);

    // Test 5: GREEN_THRESHOLD writes, byte strobes, and retention.
    // Test 5A: Update Both Green Thresholds
    axi_write(6'h0C, 32'h0000FA78, 4'b1111);
    expect_threshold("Test 5A: Update Both Green Thresholds", 6'h0C, 8'd120, 8'd250);
    // Test 5B: Update Minimum Green Threshold
    axi_write(6'h0C, 32'h00000050, 4'b0001);
    expect_threshold("Test 5B: Update Minimum Green Threshold", 6'h0C, 8'd80, 8'd250);
    // Test 5C: Update Maximum Green Threshold
    axi_write(6'h0C, 32'h0000C800, 4'b0010);
    expect_threshold("Test 5C: Update Maximum Green Threshold", 6'h0C, 8'd80, 8'd200);
    // Test 5D: Ignore Reserved Upper Bytes
    axi_write(6'h0C, 32'hFFFF0000, 4'b1100);
    expect_threshold("Test 5D: Ignore Reserved Upper Bytes", 6'h0C, 8'd80, 8'd200);
    // Test 5E: Ignore Writes With No Active Byte Strobes
    axi_write(6'h0C, 32'h00000000, 4'b0000);
    expect_threshold("Test 5E: Ignore Writes With No Active Byte Strobes", 6'h0C, 8'd80, 8'd200);
    // Test 5F: Maximum Green Threshold Values and Reserved Bit Protection
    axi_write(6'h0C, 32'hFFFFFFFF, 4'b1111);
    expect_threshold("Test 5F: Maximum Green Threshold Values and Reserved Bit Protection", 6'h0C, 8'd255, 8'd255);
    // Test 5G: Green Threshold Register Retention
    repeat (10) @(posedge S_AXI_ACLK);
    expect_threshold("Test 5G: Green Threshold Register Retention", 6'h0C, 8'd255, 8'd255);

    // Test 6: BLUE_THRESHOLD writes, byte strobes, and retention.
    // Test 6A: Update Both Blue Thresholds
    axi_write(6'h10, 32'h0000B423, 4'b1111);
    expect_threshold("Test 6A: Update Both Blue Thresholds", 6'h10, 8'd35, 8'd180);
    // Test 6B: Update Minimum Blue Threshold
    axi_write(6'h10, 32'h00000014, 4'b0001);
    expect_threshold("Test 6B: Update Minimum Blue Threshold", 6'h10, 8'd20, 8'd180);
    // Test 6C: Update Maximum Blue Threshold
    axi_write(6'h10, 32'h0000A000, 4'b0010);
    expect_threshold("Test 6C: Update Maximum Blue Threshold", 6'h10, 8'd20, 8'd160);
    // Test 6D: Ignore Reserved Upper Bytes
    axi_write(6'h10, 32'hFFFF0000, 4'b1100);
    expect_threshold("Test 6D: Ignore Reserved Upper Bytes", 6'h10, 8'd20, 8'd160);
    // Test 6E: Ignore Writes With No Active Byte Strobes
    axi_write(6'h10, 32'h00000000, 4'b0000);
    expect_threshold("Test 6E: Ignore Writes With No Active Byte Strobes", 6'h10, 8'd20, 8'd160);
    // Test 6F: Maximum Blue Threshold Values and Reserved Bit Protection
    axi_write(6'h10, 32'hFFFFFFFF, 4'b1111);
    expect_threshold("Test 6F: Maximum Blue Threshold Values and Reserved Bit Protection", 6'h10, 8'd255, 8'd255);
    // Test 6G: Blue Threshold Register Retention
    repeat (10) @(posedge S_AXI_ACLK);
    expect_threshold("Test 6G: Blue Threshold Register Retention", 6'h10, 8'd255, 8'd255);

    // Test 7: Cross-channel address isolation using distinct values.
    axi_write(6'h08, 32'h0000DC64, 4'hF);
    expect_threshold("Test 7A: Red write changes red only", 6'h08, 8'd100, 8'd220);
    expect_threshold("Test 7B: Green unchanged after red write", 6'h0C, 8'd255, 8'd255);
    expect_threshold("Test 7C: Blue unchanged after red write", 6'h10, 8'd255, 8'd255);
    axi_write(6'h0C, 32'h0000C850, 4'hF);
    expect_threshold("Test 7D: Green write changes green only", 6'h0C, 8'd80, 8'd200);
    expect_threshold("Test 7E: Red unchanged after green write", 6'h08, 8'd100, 8'd220);
    expect_threshold("Test 7F: Blue unchanged after green write", 6'h10, 8'd255, 8'd255);
    axi_write(6'h10, 32'h0000A014, 4'hF);
    expect_threshold("Test 7G: Blue write changes blue only", 6'h10, 8'd20, 8'd160);
    expect_threshold("Test 7H: Red unchanged after blue write", 6'h08, 8'd100, 8'd220);
    expect_threshold("Test 7I: Green unchanged after blue write", 6'h0C, 8'd80, 8'd200);
    expect_control("Test 7J: CONTROL unchanged after threshold writes", 2'b01);
    check("Test 7K: No command pulses from ordinary writes", apply_count == 0 && snapshot_count == 0);

    // Test 8: STATUS bit mapping. These forced values are simulated CDC outputs.
    force uut.object_valid = 1'b1;
    expect_read("Test 8A: STATUS object_valid bit", 6'h04, 32'h00000001);
    force uut.object_valid = 1'b0;
    force uut.center_valid = 1'b1;
    expect_read("Test 8B: STATUS center_valid bit", 6'h04, 32'h00000002);
    force uut.center_valid = 1'b0;
    force uut.config_busy = 1'b1;
    expect_read("Test 8C: STATUS config_busy bit", 6'h04, 32'h00000004);
    force uut.config_busy = 1'b0;
    force uut.snapshot_busy = 1'b1;
    expect_read("Test 8D: STATUS snapshot_busy bit", 6'h04, 32'h00000008);
    force uut.snapshot_busy = 1'b0;
    force uut.snapshot_valid = 1'b1;
    expect_read("Test 8E: STATUS snapshot_valid bit", 6'h04, 32'h00000010);
    force uut.snapshot_valid = 1'b0;
    force uut.pixel_clk_locked = 1'b1;
    expect_read("Test 8F: STATUS pixel_clk_locked bit", 6'h04, 32'h00000020);
    force uut.object_valid = 1'b1;
    force uut.center_valid = 1'b1;
    force uut.snapshot_valid = 1'b1;
    expect_read("Test 8G: Combined STATUS flags", 6'h04, 32'h00000033);

    // Test 9: Read nonzero snapshot results, including upper coordinate bits.
    // Coherent example box: (123,77) to (1101,663), center (612,370).
    force uut.x_min = 11'd123;
    force uut.x_max = 11'd1101;
    force uut.y_min = 10'd77;
    force uut.y_max = 10'd663;
    force uut.x_center = 11'd612;
    force uut.y_center = 10'd370;
    force uut.frame_count = 32'h89ABCDEF;
    expect_read("Test 9A: X_MIN snapshot", 6'h14, 32'd123);
    expect_read("Test 9B: X_MAX snapshot", 6'h18, 32'd1101);
    expect_read("Test 9C: Y_MIN snapshot", 6'h1C, 32'd77);
    expect_read("Test 9D: Y_MAX snapshot", 6'h20, 32'd663);
    expect_read("Test 9E: X_CENTER snapshot", 6'h24, 32'd612);
    expect_read("Test 9F: Y_CENTER snapshot", 6'h28, 32'd370);
    expect_read("Test 9G: FRAME_COUNT snapshot", 6'h2C, 32'h89ABCDEF);

    // Test 10: COMMAND pulses, busy gating, byte strobes, and write-only reads.
    expect_command("Test 10A: Zero command", 32'd0, 4'hF, 0, 0);
    expect_command("Test 10B: Apply configuration", 32'd1, 4'hF, 1, 0);
    expect_command("Test 10C: Capture snapshot", 32'd2, 4'hF, 0, 1);
    expect_command("Test 10D: Both commands", 32'd3, 4'hF, 1, 1);
    force uut.config_busy = 1'b1;
    expect_command("Test 10E: Config busy blocks apply only", 32'd3, 4'hF, 0, 1);
    force uut.config_busy = 1'b0;
    force uut.snapshot_busy = 1'b1;
    expect_command("Test 10F: Snapshot busy blocks capture only", 32'd3, 4'hF, 1, 0);
    force uut.config_busy = 1'b1;
    expect_command("Test 10G: Both busy block both commands", 32'd3, 4'hF, 0, 0);
    force uut.config_busy = 1'b0;
    force uut.snapshot_busy = 1'b0;
    expect_command("Test 10H: Upper-byte strobes cannot trigger command", 32'd3, 4'b1110, 0, 0);
    expect_command("Test 10I: No strobes cannot trigger command", 32'd3, 4'b0000, 0, 0);
    expect_command("Test 10J: Reserved bits alone cannot trigger command", 32'hFFFFFFFC, 4'hF, 0, 0);
    expect_command("Test 10K: Lowest byte only and reserved bits ignored", 32'hFFFFFFFF, 4'b0001, 1, 1);
    expect_command("Test 10L: Repeat accepted command", 32'd1, 4'hF, 1, 0);

    // Test 11: AXI channel timing and backpressure.
    axi_write_delayed(6'h00, 32'd3, 4'hF, 0, 4);
    expect_control("Test 11A: AW arrives before W", 2'b11);
    axi_write_delayed(6'h00, 32'd1, 4'hF, 4, 0);
    expect_control("Test 11B: W arrives before AW", 2'b01);
    test_write_backpressure;
    test_read_backpressure;

    // Test 12: Read-only and reserved addresses.
    // Attempt a write, then confirm the externally visible value is unchanged.
    axi_write(6'h04, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12A: STATUS Write Protection", 6'h04, 32'h00000033);
    axi_write(6'h14, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12B: X_MIN Write Protection", 6'h14, 32'h0000007B);
    axi_write(6'h18, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12C: X_MAX Write Protection", 6'h18, 32'h0000044D);
    axi_write(6'h1C, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12D: Y_MIN Write Protection", 6'h1C, 32'h0000004D);
    axi_write(6'h20, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12E: Y_MAX Write Protection", 6'h20, 32'h00000297);
    axi_write(6'h24, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12F: X_CENTER Write Protection", 6'h24, 32'h00000264);
    axi_write(6'h28, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12G: Y_CENTER Write Protection", 6'h28, 32'h00000172);
    axi_write(6'h2C, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12H: FRAME_COUNT Write Protection", 6'h2C, 32'h89ABCDEF);
    axi_write(6'h34, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12I: Reserved 0x34 Write Protection", 6'h34, 32'h00000000);
    axi_write(6'h38, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12J: Reserved 0x38 Write Protection", 6'h38, 32'h00000000);
    axi_write(6'h3C, 32'hFFFFFFFF, 4'hF);
    expect_read("Test 12K: Reserved 0x3C Write Protection", 6'h3C, 32'h00000000);
    expect_control("Test 12L: CONTROL unaffected by protected writes", 2'b10);
    expect_threshold("Test 12M: Red unaffected by protected writes", 6'h08, 8'd100, 8'd220);
    expect_threshold("Test 12N: Green unaffected by protected writes", 6'h0C, 8'd80, 8'd200);
    expect_threshold("Test 12O: Blue unaffected by protected writes", 6'h10, 8'd20, 8'd160);
    check("Test 12P: No extra command pulses", apply_count == 5 && snapshot_count == 4);

    // Test 13: Reset again after configuration changes.
    // Mock CDC values are explicitly cleared; this does not test real CDC reset.
    @(negedge S_AXI_ACLK);
    S_AXI_ARESETN = 1'b0;
    force uut.object_valid = 1'b0;
    force uut.center_valid = 1'b0;
    force uut.config_busy = 1'b0;
    force uut.snapshot_busy = 1'b0;
    force uut.snapshot_valid = 1'b0;
    force uut.pixel_clk_locked = 1'b0;
    force uut.x_min = 11'd0;
    force uut.x_max = 11'd0;
    force uut.y_min = 10'd0;
    force uut.y_max = 10'd0;
    force uut.x_center = 11'd0;
    force uut.y_center = 10'd0;
    force uut.frame_count = 32'd0;
    repeat (5) @(posedge S_AXI_ACLK);
    @(negedge S_AXI_ACLK);
    check("Test 13A: Second reset clears control and commands",
          {uut.overlay_en, uut.tracker_en, uut.apply_config, uut.capture_snapshot} === 4'b0000);
    check("Test 13B: Second reset clears AXI responses",
          S_AXI_BVALID === 1'b0 && S_AXI_RVALID === 1'b0 && S_AXI_RDATA === 32'd0 &&
          S_AXI_AWREADY === 1'b0 && S_AXI_WREADY === 1'b0 && S_AXI_ARREADY === 1'b0 && uut.aw_en === 1'b1);
    S_AXI_ARESETN = 1'b1;
    expect_control("Test 13C: CONTROL reset readback", 2'b00);
    expect_threshold("Test 13D: Red reset readback", 6'h08, 8'd200, 8'd255);
    expect_threshold("Test 13E: Green reset readback", 6'h0C, 8'd0, 8'd50);
    expect_threshold("Test 13F: Blue reset readback", 6'h10, 8'd0, 8'd50);
    expect_read("Test 13G: STATUS reset readback (mock CDC)", 6'h04, 32'd0);
    expect_read("Test 13H: FRAME_COUNT reset readback (mock CDC)", 6'h2C, 32'd0);

    // Simulation summary. A handshake error also contributes to error_count.
    $display("----------------------------------------");
    $display("Verification checks executed = %0d", check_count);
    if (error_count == 0)
        $display("ALL TESTS PASSED");
    else
        $display("TESTBENCH FAILED: Total Errors = %0d", error_count);
    $display("----------------------------------------");
    $finish;
end
endmodule
