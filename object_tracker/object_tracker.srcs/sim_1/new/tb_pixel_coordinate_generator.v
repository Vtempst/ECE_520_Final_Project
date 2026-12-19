`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 12:09:18 AM
// Design Name: 
// Module Name: tb_pixel_coordinate_generator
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


module tb_pixel_coordinate_generator;
parameter clk_period = 13.468; // T = 1 / f, T = 1 / 74.25 x 10^6 = 13.468 ns
parameter H_ACTIVE = 4;
parameter V_ACTIVE = 3;
parameter VSYNC_POLARITY = 1'b1;
parameter H_BLANK_CYCLES = 3;

reg pixel_clk;
reg rst_n;
reg vsync;
reg de;
wire [$clog2(H_ACTIVE)-1:0] pixel_x;
wire [$clog2(V_ACTIVE)-1:0] pixel_y;
wire pixel_valid;
wire frame_start;
wire frame_end;

integer error_count = 0;
integer i;
integer j;
integer k;

pixel_coordinate_generator #(
    .H_ACTIVE(H_ACTIVE),
    .V_ACTIVE(V_ACTIVE),
    .VSYNC_POLARITY(VSYNC_POLARITY)
) uut (
    .pixel_clk(pixel_clk),
    .rst_n(rst_n),
    .vsync(vsync),
    .de(de),
    .pixel_x(pixel_x),
    .pixel_y(pixel_y),
    .pixel_valid(pixel_valid),
    .frame_start(frame_start),
    .frame_end(frame_end)
    );
    
initial begin
    pixel_clk = 1'b0;
    forever #(clk_period / 2) pixel_clk = ~pixel_clk;
end

initial begin
    // Test Case 1: Reset
    rst_n = 0;
    vsync = VSYNC_POLARITY;
    de = 0;
    repeat (5) @(posedge pixel_clk);
    @(negedge pixel_clk);
    if ((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) || (frame_start !== 0) || 
       (frame_end !== 0) || (uut.frame_synced !== 1'b0) || (uut.frame_complete !== 1'b0)) begin
       
        $error("Test RESET FAILED at %0t: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, frame_start=%0d, \
        frame_end=%0d, frame_synced=%0d, frame_complete=%0d", $time, pixel_x, pixel_y, 
        pixel_valid, frame_start, frame_end, uut.frame_synced, uut.frame_complete);
        
        error_count = error_count + 1;
    end else begin
        $display("RESET PASSED");
    end   
    rst_n = 1;
    vsync = ~VSYNC_POLARITY;

    
    // Test Case 2: Test active pixels before sync
    de = 1;
    repeat (5) @(posedge pixel_clk);
    @(negedge pixel_clk);
    if ((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) || 
       (frame_start !== 0) || (frame_end !== 0) || (uut.frame_synced !== 1'b0) || 
       (uut.frame_complete !== 1'b0)) begin
       
        $error("Test before SYNC FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
        pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, \
        frame_complete=%0d", $time, pixel_x, pixel_y, pixel_valid, frame_start, 
        frame_end, uut.frame_synced, uut.frame_complete);
        
        error_count = error_count + 1;
    end else begin
        $display("Test before SYNC PASSED");
    end   
    de = 0;
    
    //Test Case 3: Vsync
    vsync = VSYNC_POLARITY;
    repeat (3) @(posedge pixel_clk);
    @(negedge pixel_clk);
    if ((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) || (frame_start !== 0) || 
       (frame_end !== 0) || (uut.frame_synced !== 1'b1) || (uut.frame_complete !== 1'b0)) begin
       
        $error("Test SYNC FAILED at %0t: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, frame_start=%0d, \
        frame_end=%0d, frame_synced=%0d, frame_complete=%0d", $time, pixel_x, pixel_y, pixel_valid, 
        frame_start, frame_end, uut.frame_synced, uut.frame_complete);
        
        error_count = error_count + 1;
    end else begin
        $display("Test SYNC PASSED");
    end  
    vsync = ~VSYNC_POLARITY;
    
    //Test Case 4: Horizontal Counting
    de = 1;
    #1;
    for(i = 0; i < H_ACTIVE; i = i + 1) begin
        if((pixel_x !== i) || (pixel_y !== 0) || (pixel_valid !== 1) || 
        (frame_start !== (i == 0)) || (frame_end !== 0)) begin
        $error("Horizontal Counting failed at %0t: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, \
        frame_start = %0d when i=%0d, frame_end=%0d", $time, pixel_x, pixel_y, pixel_valid, 
        frame_start, i, frame_end);
        error_count = error_count + 1;      
        end else begin
            $display("Horizontal Iteration #%0d PASSED", i);
        end
        @(posedge pixel_clk);  
        @(negedge pixel_clk);
    end
    if((pixel_x !== 0) || (pixel_y !== 1) || (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
        $error("End of Horizontal line FAILED at %0t: pixel_x=%0d, pixel_y=%0d, frame_synced=%0d, \
        frame_complete=%0d", $time, pixel_x, pixel_y, uut.frame_synced, uut.frame_complete);
        error_count = error_count + 1;
    end else begin
        $display("End of Horizontal line PASSED");
    end
    de = 0;
    
    //Test Case 5: Horizontal Blanking
    for(j = 0; j < H_BLANK_CYCLES; j = j + 1) begin
        @(posedge pixel_clk);
        @(negedge pixel_clk);
        
        if((pixel_x !== 0) || (pixel_y !== 1) || (pixel_valid !== 0) || (frame_start !== 0) || 
        (frame_end !== 0) || (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
            $error("Horizontal Blanking Test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, \
            frame_start=%0d, frame_end=%0d, uut.frame_synced=%0d, uut.frame_complete=%0d", $time, pixel_x, 
            pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced, uut.frame_complete);
            
            error_count = error_count + 1;
        end else begin
            $display("Horizontal Blanking Test Iterration #%0d PASSED", j);
        end
    end
    
    //Test Case 6: Vertical Counting
    for(j = 1; j < V_ACTIVE; j = j + 1) begin
        de = 1;
        #1;
        for(i = 0; i < H_ACTIVE; i = i + 1) begin
            if((pixel_x !== i) || (pixel_y !== j) || (pixel_valid !== 1) ||
               (frame_start !== 0) || (frame_end !== (i == H_ACTIVE - 1 && j == V_ACTIVE - 1)) || 
               (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
                $error("Vertical test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
                pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
                $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
                uut.frame_complete);
                error_count = error_count + 1;
            end else begin
                $display("Vertical test PASSED for coordinate (%0d, %0d)", i, j);
            end
            @(posedge pixel_clk);
            @(negedge pixel_clk);
        end
        de = 0;
        // Horizontal Blanking
        if (j != (V_ACTIVE - 1)) begin
            for(k = 0; k < H_BLANK_CYCLES; k = k + 1) begin
                @(posedge pixel_clk);
                @(negedge pixel_clk);
                
                if((pixel_x !== 0) || (pixel_y !== (j + 1)) || (pixel_valid !== 0) || (frame_start !== 0) || 
                (frame_end !== 0) || (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
                    $error("Horizontal Blanking Test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, \
                    frame_start=%0d, frame_end=%0d, uut.frame_synced=%0d, uut.frame_complete=%0d", $time, pixel_x, 
                    pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced, uut.frame_complete);
                    
                    error_count = error_count + 1;
                end else begin
                    $display("Horizontal Blanking Test in row %0d, %0d Blank Cycles PASSED", j, (k+1));
                end
            end
        end
    end
    
    //Test Case 7: Frame Completion
    #1;
    if((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) ||
       (frame_start !== 0) || (frame_end !== 0) || 
       (uut.frame_synced !== 1) || (uut.frame_complete !== 1)) begin
     $error("Frame Completion test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
            pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
            $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
            uut.frame_complete);
     error_count = error_count + 1;
     end else begin
        $display("Frame Completion test PASSED");
     end
     
     //Test Case 8: Reject pixels after frame completion
     @(posedge pixel_clk);
     @(negedge pixel_clk);
     de = 1;
     for(i = 0; i < 5; i = i + 1) begin
        @(posedge pixel_clk);
        @(negedge pixel_clk);
        if((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) ||
           (frame_start !== 0) || (frame_end !== 0) || 
           (uut.frame_synced !== 1) || (uut.frame_complete !== 1)) begin
         $error("Reject Pixel after frame completion test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
                pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
                $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
                uut.frame_complete);
         error_count = error_count + 1;
         end else begin
            $display("Reject Pixel after frame completion test PASSED at interation %0d", (i+1));
         end
     end
     de = 0;
     
     //Test Case 9: Consecutive Frames
     vsync = VSYNC_POLARITY;
     repeat (3) @(posedge pixel_clk);
     @(negedge pixel_clk);
     if((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) ||
         (frame_start !== 0) || (frame_end !== 0) || 
         (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
         $error("Sync next frame test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
                pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
                $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
                uut.frame_complete);
         error_count = error_count + 1;
         end else begin
            $display("Sync next frame test PASSED");
        end
        vsync = ~VSYNC_POLARITY;
        for(j = 0; j < V_ACTIVE; j = j + 1) begin
        de = 1;
        #1;
        for(i = 0; i < H_ACTIVE; i = i + 1) begin
            if((pixel_x !== i) || (pixel_y !== j) || (pixel_valid !== 1) ||
               (frame_start !== ((i == 0) && (j == 0))) || (frame_end !== (i == H_ACTIVE - 1 && j == V_ACTIVE - 1)) || 
               (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
                $error("Vertical test FAILED in Consecutive Frame Test at %0t: pixel_x=%0d, pixel_y=%0d, \
                pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
                $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
                uut.frame_complete);
                error_count = error_count + 1;
            end else begin
                $display("Vertical test PASSED for coordinate (%0d, %0d) in Consectutive Frame Test", i, j);
            end
            @(posedge pixel_clk);
            @(negedge pixel_clk);
        end
        de = 0;
        // Horizontal Blanking
        if (j != (V_ACTIVE - 1)) begin
            for(k = 0; k < H_BLANK_CYCLES; k = k + 1) begin
                @(posedge pixel_clk);
                @(negedge pixel_clk);
                
                if((pixel_x !== 0) || (pixel_y !== (j + 1)) || (pixel_valid !== 0) || (frame_start !== 0) || 
                (frame_end !== 0) || (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
                    $error("Horizontal Blanking Test in Consectutive Frame FAILED at %0t: pixel_x=%0d, pixel_y=%0d, pixel_valid=%0d, \
                    frame_start=%0d, frame_end=%0d, uut.frame_synced=%0d, uut.frame_complete=%0d", $time, pixel_x, 
                    pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced, uut.frame_complete);
                    
                    error_count = error_count + 1;
                end else begin
                    $display("Horizontal Blanking Test in Consectutive Frame row %0d, %0d Blank Cycles PASSED", j, (k + 1));
                end
            end
        end
    end
    #1;
    if((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) ||
           (frame_start !== 0) || (frame_end !== 0) || 
           (uut.frame_synced !== 1) || (uut.frame_complete !== 1)) begin
        $error("Frame Completion test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
                pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
                $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
                uut.frame_complete);
        error_count = error_count + 1;
        end else begin
            $display("Consecutive Frame Completion test PASSED");
    end
    
    //Test Case 10: Reset during active frame  
    vsync = VSYNC_POLARITY;
    repeat (3) @(posedge pixel_clk);
    @(negedge pixel_clk);
    vsync = ~VSYNC_POLARITY;
    de = 1;
    repeat (6) @(posedge pixel_clk);
    @(negedge pixel_clk);
    if((pixel_x !== (6 % H_ACTIVE)) || (pixel_y !== (6 / H_ACTIVE)) || (pixel_valid !== 1) ||
       (frame_start !== 0) || (frame_end !== 0) || 
       (uut.frame_synced !== 1) || (uut.frame_complete !== 0)) begin
    $error("Before Reset during active frame test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
            pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
            $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
            uut.frame_complete);
    error_count = error_count + 1;
    end else begin
        $display("Before Reset during active frame test PASSED");
    end
    rst_n = 0;
    @(posedge pixel_clk);
    @(negedge pixel_clk);
    if((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) ||
       (frame_start !== 0) || (frame_end !== 0) || 
       (uut.frame_synced !== 0) || (uut.frame_complete !== 0)) begin
    $error("Reset during active frame test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
            pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, frame_complete=%0d", 
            $time, pixel_x, pixel_y, pixel_valid, frame_start, frame_end, uut.frame_synced,
            uut.frame_complete);
    error_count = error_count + 1;
    end else begin
        $display("Reset during active frame test PASSED");
    end
    rst_n = 1;
    repeat (5) @(posedge pixel_clk);
    @(negedge pixel_clk);
    if ((pixel_x !== 0) || (pixel_y !== 0) || (pixel_valid !== 0) || 
       (frame_start !== 0) || (frame_end !== 0) || (uut.frame_synced !== 1'b0) || 
       (uut.frame_complete !== 1'b0)) begin
       
        $error("Test after Reset during active frame test FAILED at %0t: pixel_x=%0d, pixel_y=%0d, \
        pixel_valid=%0d, frame_start=%0d, frame_end=%0d, frame_synced=%0d, \
        frame_complete=%0d", $time, pixel_x, pixel_y, pixel_valid, frame_start, 
        frame_end, uut.frame_synced, uut.frame_complete);
        
        error_count = error_count + 1;
    end else begin
        $display("Test after Reset during active frame test PASSED");
    end
    de = 0;
    
    //Final TB Summary
    if(error_count == 0) begin
        $display("ALL TESTS PASSED");
    end else begin
        $display("TESTBENCH FAILED - TOTAL ERRORS: %0d", error_count);
    end
    $finish;   
end
endmodule
