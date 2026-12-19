`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 01:43:27 AM
// Design Name: 
// Module Name: tb_config_cdc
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


module tb_config_cdc;
    reg axi_clk = 1'b0;
    reg pixel_clk = 1'b0;
    reg cdc_arst_n = 1'b0;
    wire axi_rst_n, pixel_rst_n;
    always #5 axi_clk = ~axi_clk;
    always #6.734 pixel_clk = ~pixel_clk;
    cdc_reset_sync rst_axi(axi_clk, cdc_arst_n, axi_rst_n);
    cdc_reset_sync rst_pixel(pixel_clk, cdc_arst_n, pixel_rst_n);

    reg apply_config = 1'b0;
    reg [49:0] config_axi = 50'd0;
    wire config_busy;
    wire [49:0] config_pixel;
    wire config_valid_pixel;
    reg config_accept_pixel = 1'b0;
    localparam [49:0] A = {2'b11, 8'd200, 8'd255, 8'd0, 8'd50, 8'd0, 8'd50};
    localparam [49:0] B = {2'b01, 8'd3, 8'd21, 8'd120, 8'd240, 8'd5, 8'd90};
    localparam [49:0] C = {2'b10, 8'hAA, 8'hCC, 8'h55, 8'h77, 8'h11, 8'h33};
    integer checks = 0;
    integer errors = 0;
    integer accepted = 0;

    config_cdc uut (
        .axi_clk(axi_clk), .axi_rst_n(axi_rst_n),
        .pixel_clk(pixel_clk), .pixel_rst_n(pixel_rst_n),
        .apply_config(apply_config), .config_axi(config_axi),
        .config_busy(config_busy), .config_pixel(config_pixel),
        .config_valid_pixel(config_valid_pixel), .config_accept_pixel(config_accept_pixel)
    );

    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n) accepted <= 0;
        else if (config_valid_pixel && config_accept_pixel) accepted <= accepted + 1;
    end

    task check;
        input condition;
        input [8*100-1:0] message;
        begin
            checks = checks + 1;
            if (condition !== 1'b1) begin
                $error("FAIL: %0s", message); errors = errors + 1;
            end else $display("PASS: %0s", message);
        end
    endtask

    task send_config;
        input [49:0] value;
        begin
            @(negedge axi_clk);
            config_axi = value;
            apply_config = 1'b1;
            @(negedge axi_clk);
            apply_config = 1'b0;
        end
    endtask

    task accept_config;
        begin
            @(negedge pixel_clk);
            config_accept_pixel = 1'b1;
            @(negedge pixel_clk);
            config_accept_pixel = 1'b0;
        end
    endtask

    initial begin
        #20000;
        $fatal(1, "config CDC watchdog: handshake timed out");
    end

    initial begin
        repeat (5) @(negedge axi_clk);
        check(config_busy === 0 && config_valid_pixel === 0 && config_pixel === 50'd0,
              "1: reset clears transfer state");
        cdc_arst_n = 1'b1;
        wait (axi_rst_n === 1'b1 && pixel_rst_n === 1'b1);
        @(negedge axi_clk);
        check(config_busy === 0 && config_valid_pixel === 0, "2: idle after reset");

        send_config(A);
        check(config_busy === 1'b1, "3: request asserts busy");
        // Software changes its staged configuration before destination acceptance.
        @(negedge axi_clk); config_axi = B;
        wait (config_valid_pixel === 1'b1);
        @(negedge pixel_clk);
        check(config_pixel === A, "4: original payload captured, not modified staging data");
        repeat (8) @(negedge pixel_clk);
        check(config_busy === 1'b1 && config_valid_pixel === 1'b1 && config_pixel === A,
              "5: backpressure holds valid, data and busy");
        send_config(C);
        repeat (4) @(negedge pixel_clk);
        check(config_pixel === A && accepted === 0, "6: command while busy is ignored");
        accept_config;
        check(config_valid_pixel === 1'b0 && accepted === 1, "7: accepted exactly once");
        wait (config_busy === 1'b0);
        repeat (5) @(negedge pixel_clk);
        check(accepted === 1 && config_valid_pixel === 0, "8: no duplicate request");

        send_config(B);
        wait (config_valid_pixel === 1'b1);
        @(negedge pixel_clk);
        check(config_pixel === B, "9: second request has new payload");
        accept_config;
        wait (config_busy === 1'b0);
        check(accepted === 2, "10: second request completes");

        send_config(C);
        wait (config_valid_pixel === 1'b1);
        @(negedge axi_clk); cdc_arst_n = 1'b0;
        repeat (3) @(negedge axi_clk);
        check(config_busy === 0 && config_valid_pixel === 0 && config_pixel === 50'd0,
              "11: common reset aborts pending transaction");
        cdc_arst_n = 1'b1;
        wait (axi_rst_n === 1'b1 && pixel_rst_n === 1'b1);
        repeat (6) @(negedge pixel_clk);
        check(config_valid_pixel === 0 && config_busy === 0 && accepted === 0,
              "12: no phantom request after reset");
        send_config(C);
        wait (config_valid_pixel === 1'b1);
        @(negedge pixel_clk);
        check(config_pixel === C, "13: request after reset carries correct data");
        accept_config;
        wait (config_busy === 1'b0);
        check(accepted === 1, "14: transfer recovers after reset");

        if (errors == 0) $display("ALL CONFIG CDC TESTS PASSED (%0d checks)", checks);
        else $fatal(1, "CONFIG CDC FAILED: %0d errors", errors);
        $finish;
    end
endmodule

