# ECE_520_Final_Project

## Overview

The project involves developing a configurable real-time color-based object tracking system. The design uses both hardware and software where video processing is performed through hardware while software creates an interface to configure object tracking features. The key aspects of the design are processing incoming hdmi video stream at a resolution of 1280 x 720 at 60 hz. The system detects objects using a configurable RGB color thresholds and calculates bounding box and center coordinates. Using the bounding box and center coordinates, it generates the bounding box and crosshair overlay. The software enables configuration and retrieve tracking results. The applications to the project is in robotics and machine vision. For example, a robot automatically follows an object detected by the object tracker.

Part List
- Zybo Z7-10 FPGA Development Board
- 2 HDMI Cable
- External Monitor

Software Used
- Vivado 2023.1: Verilog
- Vitis 2023.1: Bare-metal C Programming Language

The block diagram is displayed bellow:

![object_tracker_block_diagram](images/object_tracker_block_diagram.png)

The project is implemented on the Zybo Z7-10 which consists of Arm Cortex-A9 processor and Xilinx FPGA programmable logic. The programmable logic (PL) performs the real-time video processing while the processing system (PS) communicates with the programmable logic through a custom AXI4-Lite controller that allows the user to dynamically configure the RGB thresholds, enable or disable tracking and overlay, and retrieve object coordinates.

![object_tracker_system_architecture](images/object_tracker_system_architecture.png)

## Programmable Logic (PL):

| Module | Function |
| :--- | :--- |
| `dvi2rgb` | Decodes TMDS signals into standard 24-bit parallel RGB data and timing signals |
| `rgb2dvi` | Encodes 24-bit parallel RGB data and timing signals into high-speed TMDS signals |
| `rgb_channel_converter` | rearranges RGB data into RBG format |
| `pixel_coordinate_generator` | Generates horizontal and vertical pixel coordinates  |
| `color_detector` | classifies a pixel as matching only when all three color thresholds are satisfied |
| `object_center_calculator` | calculates the center of the bounding box  |
| `bounding_box_tracker` | determines the minimum and maximum coordinates of detected pixels |
| `video_overlay_generator` | Generates a green bounding box around the detected object and a white crosshair at the center |
| `object_tracker_top` | integrates the video processing modules together and tracks the frame counter |

Laptop sends the video source to the Zybo Z7-10 via HDMI cord. The processed video is streamed on an external monitor using another HDMI cord. 

### dvi2rgb and rgb2dvi

The design uses two ip cores: `dvi2rgb` and `rgb2dvi`. HDMI sends the video source as a single stream of electrical pulses and `dvi2rgb` translate those pulses into RGB data. `rgb2dvi` does the opposite and converts RGB pixel data to eletrical pulses that is sent through another HDMI cable and streamed to an external monitor. The RGB pixel data represent each color component by 8-bits.

### rgb_channel_converter

The `rgb2dvi` uses RBG format rather than RGB on its 24-bit `vid_pData` input. `rgb_channel_converter` rearranges the RGB data into the RBG format.

### pixel_coordinate_generator

`pixel_coordinate_generator` calculates the location of each incoming pixel using counters. It uses a horizontal and veritical counters to determine the current pixel location. The counters are synchronized using VSYNC signal and only increments during active pixels when data enable signal is asserted. VSYNC allows the counter to start at the origin of every frame which is (0,0). The final pixel for a 1280 by 720 frame is located on (1279, 719). A horizontal resolution of 1280 pixel carries coordinate values from 0 to 1279 so it needs a counter of 11-bits. While a vertical resolution of 720 pixels has coordinate values from 0 to 719 so the bit width of the counter is 10 bits.

```
if(de && frame_synced && !frame_complete) begin
        if(pixel_x == (H_ACTIVE - 1)) begin
            if(pixel_y == (V_ACTIVE - 1)) begin
                pixel_x <= 0;
                pixel_y <= 0;
                frame_complete <= 1;
            end else begin
                pixel_x <= 0;
                pixel_y <= pixel_y + 1;           
            end
        end else begin
            pixel_x <= pixel_x + 1;
        end
```

Since pixel data is sent serially from HDMI, pixels arrive in a predictable manner so the FPGA knows each pixel's location without requiring memory. Instead of storing the entire video frame in memory, the FPGA processes each pixel as it arrives, only storing minimum and maximum coordinates in registers which reduces memory requirements and showcases continuous real-time video processing.

Another key aspect of video processing is that each frame has horizontal and vertical blanking intervals. They are inactive timing periods that allow the video signal to reset and stay synchronized. Horizontal blanking separates individual video rows while vertical blanking separates consecutive video frames.

`pixel_coordinate_generator` is also parameterized to support different video resolutions and VSYNC polarities. Coordinate register widths are automatically calculated using `$clog2()`.

### color_detector 

`color_detector` separates the 24-bit pixel data from the HDMI into three 8-bit rgb components and each component is compared to its respective minimum and maximum thresholds. A pixel is classified as a matching pixel when all three color components satisfy their threshold conditions.

```
assign red_match = ((red >= red_min) && (red <= red_max));
assign green_match = ((green >= green_min) && (green <= green_max));
assign blue_match = ((blue >= blue_min) && (blue <= blue_max));
assign color_detected = (red_match && green_match && blue_match && pixel_valid);
```

### bounding_box_tracker

`bounding_box_tracker` uses the coordinates of the matching pixel to determine minimum and maximum horizontal and vertical boundaries. It updates the working coordinate registers whenever a matching pixel extends the existing boundaries. Once the final pixel is processed, it stores the values from the working coordinate register to the actual x-min, x-max, y-min, and y-max register.

The design is one frame behind. The bounding box represents the object's position from the previous frame. It must finish processing before it knows the complete boundaries of the box. The bounding box calculates the current frame's coordinates while the overlay generator concurrently displays the previous frame's results.

```
if(pixel_x < x_min_work) begin
x_min_work <= pixel_x;
end
if(pixel_x > x_max_work) begin
          x_max_work <= pixel_x;
end
if(pixel_y < y_min_work) begin
           y_min_work <= pixel_y;
end
if(pixel_y > y_max_work) begin
            y_max_work <= pixel_y;
end

if(frame_end_d) begin
            if(object_found) begin
                x_min <= x_min_work;
                x_max <= x_max_work;
                y_min <= y_min_work;
                y_max <= y_max_work;
                object_valid <= 1;
```

### object_center_calculator

`object_center_calculator` determines the bounding box center by adding the minimum and maximum coordinates and dividing the sum by two.

```
assign x_sum = x_min + x_max;
assign y_sum = y_min + y_max;

assign x_center = object_valid ? (x_sum >> 1) : 1'b0;
assign y_center = object_valid ? (y_sum >> 1) : 1'b0;

assign center_valid = object_valid;
```

### video_overlay_generator

`video_overlay_generator` compares
the current pixel coordinate against the bounding box and center coordinates calculated from the previous frame. If the pixel is located on the bounding box boundaries, its RGB value is replaced with green while pixels located in the crosshair are replaced with white pixel. All other pixels retain their original color values if the pixels is not classified as part of the bounding box or crosshair.

```
assign box_detected = (top_edge || bottom_edge || left_edge || right_edge ) && (object_valid) && (pixel_valid);

assign horizontal_crosshair = ((pixel_y == y_center) && (crosshair_x_min <= pixel_x && pixel_x <= crosshair_x_max));
assign vertical_crosshair = ((pixel_x == x_center) && (crosshair_y_min <= pixel_y && pixel_y <= crosshair_y_max));

assign rgb_out = crosshair_detected ? CROSSHAIR_COLOR:
                 (box_detected ? BOX_COLOR : rgb_in);
```

### object_tracker_top

The `object_tracker_top` is the highest-level module in the design that instantiates and connects the sub-modules. It passes signals between the instantiated sub-modules. The module also 

![object_tracker_top](images/object_tracker_top.png)

## Processing System (PS):

The ARM Cortex-A9 Processor executes C program developed in Vitis that provides the system configuration and object results through the serial terminal.

The PS allows the user to:
- configure the minimum and maximum RGB thresholds
- enable or disable object tracking
- enable or disable video overlay
- retrieve bounding box and center coordinates
- read frame count, valid object, valid center

## AXI4-Lite Controller

The custom AXI4-Lite is the bridge between the process and object tracker in the PL, allowing the PS to write and read registers used in the object tracker.

- 32-bit data bus
- 16 memory-mapped registers
- Base address: `0x43C00000`
- Clock Frequency: 100 Mhz

| Register Name | Access | Offset | Description |
| :--- | :--- | :--- | :--- |
| Control | R/W  | `0x00` | enables or disables object tracking and overlay|
| Status | R | `0x04` | retrieves object valid, center valid, config busy, snapshot busy, snapshot valid, pixel ready |
| RED_THRESHOLD | R/W | `0x08` | configures minimum and maximum red threshold |
| GREEN_THRESHOLD | R/W | `0x0C` | configures minimum and maximum green threshold |
| BLUE_THRESHOLD | R/W | `0x10` | configures minimum and maximum blue threshold |
| X_MIN | R | `0x14` | minimum horizontal coordinate of the detected object |
| X_MAX | R | `0x18` | maximum horizontal coordinate of the detected object |
| Y_MIN | R | `0x1C` | minimum veritical coordinate of the detected object |
| Y_MAX | R | `0x20` | maximum vertical coordinate of the detected object |
| X_CENTER | R | `0x24` | calculate horizontal center coordinate |
| Y_CENTER | R | `0x28` | calculate vertical center coordinate |
| FRAME_COUNT | R | `0x2C` | number of processed video frames at a snapshot capture |
| COMMAND | R | `0x30` | Iniates configuration or requests a tracking snapshot |

![object_tracker_controller](images/object_tracker_controller.png)

## Clock Architecture

| Clock Domain | Frequency |
| :--- | :--- |
| OnBoard System Clock | 125 MHz  |
| Pixel Clock | 74.25 Mhz |
| AXI Clock | 100 Mhz |

The pixel clock is extracted from div2rgb while AXI clock is driven by the Zynq Processing System's internal Fabric Clock (FCLK_CLK0) rather than the 125 MHz onboard system clock. 

74.25 MHz for 720p video at 60 Hz
- $f_{pixel} = H_{total} \times V_{total} \times f_{refresh}$
- $f_{pixel} = 1650\times750\times60$
- $f_{pixel} = 74.25 Mhz$

## Clock Domain Crossing (CDC)

The AXI controller and video processing operate at different clock frequencies so the CDC allows the communication between the two clock domains. 

| Module | Function |
| :--- | :--- |
| `config_cdc` | Transfers the 50-bit configuration payload from the AXI domain to the pixel domain  |
| `snapshot_cdc` | Transfers the 97-bit tracking result payload from the pixel domain to the AXI domain |
| `frame_config_manager` | Applies updated settings during vertical blanking to prevent inconsistent configurations within a frame |
| `cdc_reset_sync`| Provides asynchronous reset assertion and synchronous reset deassertion |

The request and acknowledge handshake allows the AXI controller to communicate with the object tracker even with different clock sources. The sender sends a request and holds its data stable. Once the receiver has successfully received and handle the data, it sends an acknowledge signal back to the sender. The protocol confirms that the transfer is complete and prevents the data from being overwritten prematurely. 

## Design Summary Verification

The design has a self-checking testbench for every module.

### tb_pixel_coordinate_generator

| Test Case | Description |
| :--- | :--- |
| 1 | Reset |
| 2 | Test active pixels before sync |
| 3 | VSync |
| 4 | Horizontal Counting |
| 5 | Horizontal Blanking |
| 6 | Vertical Counting |
| 7 | Frame Completion |
| 8 | Reject pixels after frame completion |
| 9 | Consecutive Frames |
| 10 | Reset during active frame |

### tb_rgb_channel_converter

| Test Case | Description |
| :--- | :--- |
| 1 | Black `24'h000000`|
| 2 | Red `24'hFF0000`|
| 3 | Green `24'h00FF00`|
| 4 | Blue `24'h0000FF`|
| 5 | White `24'hFFFFFF`|
| 6 | Mixed `24'h123456` |
| 7 | Mixed `24'hABCDEF`|

### tb_color_detector

| Test Case | Description |
| :--- | :--- |
| 1 | Valid color |
| 2 | Red below minimum |
| 3 | Red above maximum |
| 4 | Green below minimum |
| 5 | Green above maximum |
| 6 | Blue below minimum |
| 7 | Blue above maximum |
| 8 | Exact minimum thresholds |
| 9 | Exact maximum thresholds |
| 10 | Matching color with an invalid pixel |
| 11 | Minimum greater than maximum |
| 12 | Minimum equal to maximum |
| 13 | Full RGB threshold range |
| 14 | Color Detector response to changes in threshold without changing the incoming RGB pixel |

### tb_bounding_box_tracker

| Test Case | Description |
| :--- | :--- |
| 1 | Reset |
| 2 | working registers cleared when new frame begins without a matching pixel |
| 3 | First matching pixel |
| 4 | X minimum expanded |
| 5 | X maximum expanded |
| 6 | Y minimum expanded |
| 7 | Simultaneous coordinate updates |
| 8 | Matching pixel inside the bounding box |
| 9 | Nonmatching pixel |
| 10 | Frame end and completed bounding box |
| 11 | Empty Frame |
| 12 | Single-pixel object |
| 13 | Matching pixel at start of frame |
| 14 | Matching pixel at end of frame |
| 15 | Last pixel is the only matching pixel |
| 16 | Consecutive frames with moving objects |
| 17 | Previous frame output retention |
| 18 | Reset during active frame |
| 19 | Reset during pending bounding box |
| 20 | Disable tracking during an active frame |
| 21 | Ignore matching pixels while tracking is disabled |
| 22 | Reenabling tracking |
| 23 | Cancel pending bounding box |

### tb_object_center_calculator

| Test Case | Description |
| :--- | :--- |
| 1 | Invalid object with zero coordinates |
| 2 | Valid object with even coordinate sums |
| 3 | Valid object with odd coordinate sums |
| 4 | Single-pixel object |
| 5 | Object at origin |
| 6 | Full-screen bounding box |
| 7 | Horizontal arithmetic overflow prevention |
| 8 | Vertical arithmetic overflow prevention |
| 9 | Max coordinate values |
| 10 | Invalid object with nonzero coordinates |
| 11 | Changing coordinates while valid |
| 12 | Transition between valid and invalid objects |

### tb_object_tracker_top

| Test Case | Description |
| :--- | :--- |
| 1 | Reset |
| 2 | Video sync passthrough |
| 3 | RGB channel separation |
| 4 | Pixel and RGB Alignment |
| 5 | Frame without an object |
| 6 | Frame with an object |
| 7 | Previous-frame overlay verification |
| 8 | Moving object verification |
| 9 | Object disappears |
| 10 | Overlay removed |
| 11 | Threshold reconfiguration |
| 12 | Frame counter |
| 13 | Overlay disabled while tracking enabled |
| 14 | Tracking disabled with an existing object |
| 15 | Tracking reenabled |
| 16 | Overlay restored |
| 17 | Both controls disabled |
| 18 | Verify outputs after reset |

### Hardware Testing

Hardware testing verified object tracker by programming the C application to the zybo. A video was played on the external monitor to test the object tracker system. The video consists of circles moving around in the frame with different colors. The system worked as expected and a bounding box and crosshair were generated when an object matched the configuration. The system tracks the object as it moves around the frame. It also decreases and increases the bounding box boundaries depending on the object size. For example, the system was configured to detect a red object. The result is bellow:

![monitor test](images/monitor_test.png)

A green bounding box encloses the red circle and in the center is a small white crosshair. The bounding boxes shrinks or largens when the red circle shrinks or largens.

### Serial Terminal Menu

Using the serial terminal, read and write commands are tested.

The following commands can be selected:

| Command | Description |
| :--- | :--- |
| 1 | Track Red |
| 2 | Track Green |
| 3 | Track Blue |
| 4 | Track Yellow |
| 5 | Track Cyan |
| 6 | Track Magenta |
| 7 | Set Custom RGB Thresholds |
| 8 | Enable Tracker |
| 9 | Disable Tracker |
| A | Enable Overlay |
| B | Disable Overlay |
| C | Capture Snapshot |
| D | Continuous Tracking Results |
| E | Display Current Configuration |
| F | Restore Default Configuration |
| G | Display Hardware Status |
| R | Reconnect / Reapply Configuration |
| M | Display Menu |
| Q | Exit Application |

## Known Issues or Limitations

### Limitations:
- detects object primarily on their RGB values, not their shape or texture. 
- parts of the background can produce false detections that can enlarge the bounding box
- lighting and shadows can push the object outside the RGB thresholds
- multiple objects are enclosed within a single bounding box
- bounding box and crosshair are generated using the previous frame's tracking results, introducing a delay
- calculated center represents the midpoint of the bounding box, not the actual center of the detected object

## References

None