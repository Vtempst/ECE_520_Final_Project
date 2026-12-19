
`timescale 1 ns / 1 ps

module object_tracker_controller_v1_0_S00_AXI #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line

		// Width of S_AXI data bus
		parameter integer C_S_AXI_DATA_WIDTH	= 32,
		// Width of S_AXI address bus
		parameter integer C_S_AXI_ADDR_WIDTH	= 6
	)
	(
		// Users to add ports here
        input wire  pixel_clk,
        input wire  pixel_rst_n,
        input wire  pixel_clk_locked_in,
        input wire  vsync_pixel,
        input wire  de_pixel,
        input wire  pixel_result_valid,
        input wire [10:0] x_min_pixel,
        input wire [10:0] x_max_pixel,
        input wire [9:0] y_min_pixel,
        input wire [9:0] y_max_pixel,
        input wire [10:0] x_center_pixel,
        input wire [9:0] y_center_pixel,
        input wire  object_valid_pixel,
        input wire  center_valid_pixel,
        input wire [31:0] frame_count_pixel,
        output wire  tracker_en_pixel,
        output wire  overlay_en_pixel,
        output wire [7:0] r_min_pixel,
        output wire [7:0] r_max_pixel,
        output wire [7:0] g_min_pixel,
        output wire [7:0] g_max_pixel,
        output wire [7:0] b_min_pixel,
        output wire [7:0] b_max_pixel,

		// User ports ends
		// Do not modify the ports beyond this line

		// Global Clock Signal
		input wire  S_AXI_ACLK,
		// Global Reset Signal. This Signal is Active LOW
		input wire  S_AXI_ARESETN,
		// Write address (issued by master, acceped by Slave)
		input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
		// Write channel Protection type. This signal indicates the
    		// privilege and security level of the transaction, and whether
    		// the transaction is a data access or an instruction access.
		input wire [2 : 0] S_AXI_AWPROT,
		// Write address valid. This signal indicates that the master signaling
    		// valid write address and control information.
		input wire  S_AXI_AWVALID,
		// Write address ready. This signal indicates that the slave is ready
    		// to accept an address and associated control signals.
		output wire  S_AXI_AWREADY,
		// Write data (issued by master, acceped by Slave) 
		input wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
		// Write strobes. This signal indicates which byte lanes hold
    		// valid data. There is one write strobe bit for each eight
    		// bits of the write data bus.    
		input wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
		// Write valid. This signal indicates that valid write
    		// data and strobes are available.
		input wire  S_AXI_WVALID,
		// Write ready. This signal indicates that the slave
    		// can accept the write data.
		output wire  S_AXI_WREADY,
		// Write response. This signal indicates the status
    		// of the write transaction.
		output wire [1 : 0] S_AXI_BRESP,
		// Write response valid. This signal indicates that the channel
    		// is signaling a valid write response.
		output wire  S_AXI_BVALID,
		// Response ready. This signal indicates that the master
    		// can accept a write response.
		input wire  S_AXI_BREADY,
		// Read address (issued by master, acceped by Slave)
		input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
		// Protection type. This signal indicates the privilege
    		// and security level of the transaction, and whether the
    		// transaction is a data access or an instruction access.
		input wire [2 : 0] S_AXI_ARPROT,
		// Read address valid. This signal indicates that the channel
    		// is signaling valid read address and control information.
		input wire  S_AXI_ARVALID,
		// Read address ready. This signal indicates that the slave is
    		// ready to accept an address and associated control signals.
		output wire  S_AXI_ARREADY,
		// Read data (issued by slave)
		output wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
		// Read response. This signal indicates the status of the
    		// read transfer.
		output wire [1 : 0] S_AXI_RRESP,
		// Read valid. This signal indicates that the channel is
    		// signaling the required read data.
		output wire  S_AXI_RVALID,
		// Read ready. This signal indicates that the master can
    		// accept the read data and response information.
		input wire  S_AXI_RREADY
	);

	// AXI4LITE signals
	reg [C_S_AXI_ADDR_WIDTH-1 : 0] 	axi_awaddr;
	reg  	axi_awready;
	reg  	axi_wready;
	reg [1 : 0] 	axi_bresp;
	reg  	axi_bvalid;
	reg [C_S_AXI_ADDR_WIDTH-1 : 0] 	axi_araddr;
	reg  	axi_arready;
	reg [C_S_AXI_DATA_WIDTH-1 : 0] 	axi_rdata;
	reg [1 : 0] 	axi_rresp;
	reg  	axi_rvalid;

	// Example-specific design signals
	// local parameter for addressing 32 bit / 64 bit C_S_AXI_DATA_WIDTH
	// ADDR_LSB is used for addressing 32/64 bit registers/memories
	// ADDR_LSB = 2 for 32 bits (n downto 2)
	// ADDR_LSB = 3 for 64 bits (n downto 3)
	localparam integer ADDR_LSB = (C_S_AXI_DATA_WIDTH/32) + 1;
	localparam integer OPT_MEM_ADDR_BITS = 3;
	//----------------------------------------------
	//-- Signals for user logic register space example
	//------------------------------------------------
	//-- Number of Slave Registers 16
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg0;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg1;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg2;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg3;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg4;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg5;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg6;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg7;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg8;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg9;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg10;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg11;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg12;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg13;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg14;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg15;
	wire	 slv_reg_rden;
	wire	 slv_reg_wren;
	reg [C_S_AXI_DATA_WIDTH-1:0]	 reg_data_out;
	integer	 byte_index;
	reg	 aw_en;
	
	reg tracker_en;
	reg overlay_en;
	reg [7:0] r_min;
    reg [7:0] r_max;
    reg [7:0] g_min;
    reg [7:0] g_max;
    reg [7:0] b_min;
    reg [7:0] b_max;
    
    wire object_valid;
    wire center_valid;
    wire config_busy;
    wire snapshot_busy;
    wire snapshot_valid;
    wire pixel_clk_locked;
    
    reg apply_config;
    reg capture_snapshot;
    
    wire [10:0] x_min;
    wire [10:0] x_max;
    wire [9:0] y_min;
    wire [9:0] y_max;
    wire [10:0] x_center;
    wire [9:0] y_center;
    wire [31:0] frame_count;
	// I/O Connections assignments

	assign S_AXI_AWREADY	= axi_awready;
	assign S_AXI_WREADY	= axi_wready;
	assign S_AXI_BRESP	= axi_bresp;
	assign S_AXI_BVALID	= axi_bvalid;
	assign S_AXI_ARREADY	= axi_arready;
	assign S_AXI_RDATA	= axi_rdata;
	assign S_AXI_RRESP	= axi_rresp;
	assign S_AXI_RVALID	= axi_rvalid;
	// Implement axi_awready generation
	// axi_awready is asserted for one S_AXI_ACLK clock cycle when both
	// S_AXI_AWVALID and S_AXI_WVALID are asserted. axi_awready is
	// de-asserted when reset is low.

	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      axi_awready <= 1'b0;
	      aw_en <= 1'b1;
	    end 
	  else
	    begin    
	      if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en)
	        begin
	          // slave is ready to accept write address when 
	          // there is a valid write address and write data
	          // on the write address and data bus. This design 
	          // expects no outstanding transactions. 
	          axi_awready <= 1'b1;
	          aw_en <= 1'b0;
	        end
	        else if (S_AXI_BREADY && axi_bvalid)
	            begin
	              aw_en <= 1'b1;
	              axi_awready <= 1'b0;
	            end
	      else           
	        begin
	          axi_awready <= 1'b0;
	        end
	    end 
	end       

	// Implement axi_awaddr latching
	// This process is used to latch the address when both 
	// S_AXI_AWVALID and S_AXI_WVALID are valid. 

	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      axi_awaddr <= 0;
	    end 
	  else
	    begin    
	      if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en)
	        begin
	          // Write Address latching 
	          axi_awaddr <= S_AXI_AWADDR;
	        end
	    end 
	end       

	// Implement axi_wready generation
	// axi_wready is asserted for one S_AXI_ACLK clock cycle when both
	// S_AXI_AWVALID and S_AXI_WVALID are asserted. axi_wready is 
	// de-asserted when reset is low. 

	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      axi_wready <= 1'b0;
	    end 
	  else
	    begin    
	      if (~axi_wready && S_AXI_WVALID && S_AXI_AWVALID && aw_en )
	        begin
	          // slave is ready to accept write data when 
	          // there is a valid write address and write data
	          // on the write address and data bus. This design 
	          // expects no outstanding transactions. 
	          axi_wready <= 1'b1;
	        end
	      else
	        begin
	          axi_wready <= 1'b0;
	        end
	    end 
	end       

	// Implement memory mapped register select and write logic generation
	// The write data is accepted and written to memory mapped registers when
	// axi_awready, S_AXI_WVALID, axi_wready and S_AXI_WVALID are asserted. Write strobes are used to
	// select byte enables of slave registers while writing.
	// These registers are cleared when reset (active low) is applied.
	// Slave register write enable is asserted when valid address and data are available
	// and the slave is ready to accept the write address and write data.
	assign slv_reg_wren = axi_wready && S_AXI_WVALID && axi_awready && S_AXI_AWVALID;

	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      slv_reg0 <= 0;
	      slv_reg1 <= 0;
	      slv_reg2 <= 0;
	      slv_reg3 <= 0;
	      slv_reg4 <= 0;
	      slv_reg5 <= 0;
	      slv_reg6 <= 0;
	      slv_reg7 <= 0;
	      slv_reg8 <= 0;
	      slv_reg9 <= 0;
	      slv_reg10 <= 0;
	      slv_reg11 <= 0;
	      slv_reg12 <= 0;
	      slv_reg13 <= 0;
	      slv_reg14 <= 0;
	      slv_reg15 <= 0;
	      tracker_en <= 1'b0;
	      overlay_en <= 1'b0;
	      r_min <= 8'd200;
	      r_max <= 8'd255;
	      g_min <= 8'd0;
	      g_max <= 8'd50;
	      b_min <= 8'd0;
	      b_max <= 8'd50;
	      apply_config <= 1'b0;
	      capture_snapshot <= 1'b0; 
	    end 
	  else begin
	    apply_config <= 1'b0;
	    capture_snapshot <= 1'b0;
	    if (slv_reg_wren)
	      begin
	        case ( axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB] )
	          4'h0:
	              if (S_AXI_WSTRB[0] == 1'b1) begin
	                tracker_en <= S_AXI_WDATA[0];
	                overlay_en <= S_AXI_WDATA[1];
	              end  
	          4'h1:
	            begin
	               // status register is read only
	            end  
	          4'h2:
	              begin
                      if (S_AXI_WSTRB[0] == 1'b1) begin
                        r_min <= S_AXI_WDATA[7:0];
                      end
                      if (S_AXI_WSTRB[1] == 1'b1) begin
                        r_max <= S_AXI_WDATA[15:8];
                      end
	              end   
	          4'h3:
                  begin
                      if (S_AXI_WSTRB[0] == 1'b1) begin
                        g_min <= S_AXI_WDATA[7:0];
                      end
                      if (S_AXI_WSTRB[1] == 1'b1) begin
                        g_max <= S_AXI_WDATA[15:8];
                      end
                  end   
	          4'h4:
	              begin
                      if (S_AXI_WSTRB[0] == 1'b1) begin
                        b_min <= S_AXI_WDATA[7:0];
                      end
                      if (S_AXI_WSTRB[1] == 1'b1) begin
                        b_max <= S_AXI_WDATA[15:8];
                      end
	              end   
	          4'h5:
	            begin
	               // x_min register is read only
	            end  
	          4'h6:
	            begin
	               // x_max register is read only
	            end  
	          4'h7:
	            begin
	               // y_min register is read only
	            end   
	          4'h8:
	            begin
	               // y_max register is read only
	            end   
	          4'h9:
	            begin
	               // x_center register is read only
	            end  
	          4'hA:
	            begin
	               // y_center register is read only
	            end  
	          4'hB:
	            begin
	               // frame_count register is read only
	            end  
	          4'hC:
	            begin
	               if(S_AXI_WSTRB[0]) begin
	                   if (S_AXI_WDATA[0] && !config_busy && cdc_ready) begin
	                       apply_config <= 1;
                       end
	                   if (S_AXI_WDATA[1] && !snapshot_busy && cdc_ready) begin
                           capture_snapshot <= 1;
	                   end
	               end
	            end 
	          4'hD:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 13
	                slv_reg13[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          4'hE:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 14
	                slv_reg14[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          4'hF:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 15
	                slv_reg15[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          default : begin
	                      slv_reg0 <= slv_reg0;
	                      slv_reg1 <= slv_reg1;
	                      slv_reg2 <= slv_reg2;
	                      slv_reg3 <= slv_reg3;
	                      slv_reg4 <= slv_reg4;
	                      slv_reg5 <= slv_reg5;
	                      slv_reg6 <= slv_reg6;
	                      slv_reg7 <= slv_reg7;
	                      slv_reg8 <= slv_reg8;
	                      slv_reg9 <= slv_reg9;
	                      slv_reg10 <= slv_reg10;
	                      slv_reg11 <= slv_reg11;
	                      slv_reg12 <= slv_reg12;
	                      slv_reg13 <= slv_reg13;
	                      slv_reg14 <= slv_reg14;
	                      slv_reg15 <= slv_reg15;
	                    end
	        endcase
	      end
	  end
	end    

	// Implement write response logic generation
	// The write response and response valid signals are asserted by the slave 
	// when axi_wready, S_AXI_WVALID, axi_wready and S_AXI_WVALID are asserted.  
	// This marks the acceptance of address and indicates the status of 
	// write transaction.

	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      axi_bvalid  <= 0;
	      axi_bresp   <= 2'b0;
	    end 
	  else
	    begin    
	      if (axi_awready && S_AXI_AWVALID && ~axi_bvalid && axi_wready && S_AXI_WVALID)
	        begin
	          // indicates a valid write response is available
	          axi_bvalid <= 1'b1;
	          axi_bresp  <= 2'b0; // 'OKAY' response 
	        end                   // work error responses in future
	      else
	        begin
	          if (S_AXI_BREADY && axi_bvalid) 
	            //check if bready is asserted while bvalid is high) 
	            //(there is a possibility that bready is always asserted high)   
	            begin
	              axi_bvalid <= 1'b0; 
	            end  
	        end
	    end
	end   

	// Implement axi_arready generation
	// axi_arready is asserted for one S_AXI_ACLK clock cycle when
	// S_AXI_ARVALID is asserted. axi_awready is 
	// de-asserted when reset (active low) is asserted. 
	// The read address is also latched when S_AXI_ARVALID is 
	// asserted. axi_araddr is reset to zero on reset assertion.

	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      axi_arready <= 1'b0;
	      axi_araddr  <= 32'b0;
	    end 
	  else
	    begin    
	      if (~axi_arready && S_AXI_ARVALID && ~axi_rvalid)
	        begin
	          // indicates that the slave has acceped the valid read address
	          axi_arready <= 1'b1;
	          // Read address latching
	          axi_araddr  <= S_AXI_ARADDR;
	        end
	      else
	        begin
	          axi_arready <= 1'b0;
	        end
	    end 
	end       

	// Implement axi_arvalid generation
	// axi_rvalid is asserted for one S_AXI_ACLK clock cycle when both 
	// S_AXI_ARVALID and axi_arready are asserted. The slave registers 
	// data are available on the axi_rdata bus at this instance. The 
	// assertion of axi_rvalid marks the validity of read data on the 
	// bus and axi_rresp indicates the status of read transaction.axi_rvalid 
	// is deasserted on reset (active low). axi_rresp and axi_rdata are 
	// cleared to zero on reset (active low).  
	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      axi_rvalid <= 0;
	      axi_rresp  <= 0;
	    end 
	  else
	    begin    
	      if (axi_arready && S_AXI_ARVALID && ~axi_rvalid)
	        begin
	          // Valid read data is available at the read data bus
	          axi_rvalid <= 1'b1;
	          axi_rresp  <= 2'b0; // 'OKAY' response
	        end   
	      else if (axi_rvalid && S_AXI_RREADY)
	        begin
	          // Read data is accepted by the master
	          axi_rvalid <= 1'b0;
	        end                
	    end
	end    

	// Implement memory mapped register select and read logic generation
	// Slave register read enable is asserted when valid address is available
	// and the slave is ready to accept the read address.
	assign slv_reg_rden = axi_arready & S_AXI_ARVALID & ~axi_rvalid;
	always @(*)
	begin
	      // Address decoding for reading registers
	      case ( axi_araddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB] )
	        4'h0   : reg_data_out <= {30'd0, overlay_en, tracker_en};
	        4'h1   : reg_data_out <= {26'd0, pixel_clk_locked, snapshot_valid, snapshot_busy, config_busy, center_valid, object_valid};
	        4'h2   : reg_data_out <= {16'd0, r_max, r_min};
	        4'h3   : reg_data_out <= {16'd0, g_max, g_min};
	        4'h4   : reg_data_out <= {16'd0, b_max, b_min};
	        4'h5   : reg_data_out <= {21'd0, x_min};
	        4'h6   : reg_data_out <= {21'd0, x_max};
	        4'h7   : reg_data_out <= {22'd0, y_min};
	        4'h8   : reg_data_out <= {22'd0, y_max};
	        4'h9   : reg_data_out <= {21'd0, x_center};
	        4'hA   : reg_data_out <= {22'd0, y_center};
	        4'hB   : reg_data_out <= frame_count;
	        4'hC   : reg_data_out <= 32'd0;
	        default : reg_data_out <= 0;
	      endcase
	end

	// Output register or memory read data
	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      axi_rdata  <= 0;
	    end 
	  else
	    begin    
	      // When there is a valid read address (S_AXI_ARVALID) with 
	      // acceptance of read address by the slave (axi_arready), 
	      // output the read dada 
	      if (slv_reg_rden)
	        begin
	          axi_rdata <= reg_data_out;     // register read data
	        end   
	    end
	end    

	// Add user logic here

    // Coordinated CDC reset. AXI bus and staging registers retain their
    // original S_AXI_ARESETN reset; loss of video resets only the CDC path.
    wire cdc_arst_n = S_AXI_ARESETN & pixel_rst_n & pixel_clk_locked_in;
    wire axi_cdc_rst_n, pixel_cdc_rst_n;
    cdc_reset_sync axi_reset_insta (
        .clk(S_AXI_ACLK), .cdc_arst_n(cdc_arst_n), .rst_n(axi_cdc_rst_n)
    );
    cdc_reset_sync pixel_reset_insta (
        .clk(pixel_clk), .cdc_arst_n(cdc_arst_n), .rst_n(pixel_cdc_rst_n)
    );
    (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) reg [1:0] pixel_ready_sync;
    always @(posedge S_AXI_ACLK or negedge axi_cdc_rst_n) begin
        if (!axi_cdc_rst_n) pixel_ready_sync <= 2'b00;
        else pixel_ready_sync <= {pixel_ready_sync[0], pixel_cdc_rst_n};
    end
    wire cdc_ready = axi_cdc_rst_n && pixel_ready_sync[1];
    // STATUS bit 5 means lock AND coordinated CDC readiness.
    assign pixel_clk_locked = cdc_ready;

    wire [49:0] config_axi = {tracker_en, overlay_en, r_min, r_max,
                              g_min, g_max, b_min, b_max};
    wire [49:0] config_pixel;
    wire config_valid_pixel, config_accept_pixel;
    config_cdc config_cdc_insta (
        .axi_clk(S_AXI_ACLK), .axi_rst_n(axi_cdc_rst_n),
        .pixel_clk(pixel_clk), .pixel_rst_n(pixel_cdc_rst_n),
        .apply_config(apply_config && cdc_ready), .config_axi(config_axi),
        .config_busy(config_busy), .config_pixel(config_pixel),
        .config_valid_pixel(config_valid_pixel), .config_accept_pixel(config_accept_pixel)
    );
    frame_config_manager frame_config_manager_insta (
        .pixel_clk(pixel_clk), .pixel_rst_n(pixel_cdc_rst_n),
        .vsync(vsync_pixel), .de(de_pixel), .config_pixel(config_pixel),
        .config_valid_pixel(config_valid_pixel), .config_accept_pixel(config_accept_pixel),
        .tracker_en(tracker_en_pixel),
        .overlay_en(overlay_en_pixel),
        .r_min(r_min_pixel),
        .r_max(r_max_pixel),
        .g_min(g_min_pixel),
        .g_max(g_max_pixel),
        .b_min(b_min_pixel),
        .b_max(b_max_pixel)
    );
    wire [96:0] result_pixel = {frame_count_pixel, object_valid_pixel,
        center_valid_pixel, x_min_pixel, x_max_pixel, y_min_pixel, y_max_pixel,
        x_center_pixel, y_center_pixel};
    wire [96:0] snapshot_axi;
    snapshot_cdc snapshot_cdc_insta (
        .axi_clk(S_AXI_ACLK), .axi_rst_n(axi_cdc_rst_n),
        .pixel_clk(pixel_clk), .pixel_rst_n(pixel_cdc_rst_n),
        .capture_snapshot(capture_snapshot && cdc_ready), .snapshot_busy(snapshot_busy),
        .snapshot_valid(snapshot_valid), .snapshot_axi(snapshot_axi),
        .result_pixel(result_pixel), .pixel_result_valid(pixel_result_valid)
    );
    assign {frame_count, object_valid, center_valid, x_min, x_max,
            y_min, y_max, x_center, y_center} = snapshot_axi;

    
    
	// User logic ends

	endmodule