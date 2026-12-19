/******************************************************************************
*
* Copyright (C) 2009 - 2014 Xilinx, Inc.  All rights reserved.
*
* Permission is hereby granted, free of charge, to any person obtaining a copy
* of this software and associated documentation files (the "Software"), to deal
* in the Software without restriction, including without limitation the rights
* to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
* copies of the Software, and to permit persons to whom the Software is
* furnished to do so, subject to the following conditions:
*
* The above copyright notice and this permission notice shall be included in
* all copies or substantial portions of the Software.
*
* Use of the Software is limited solely to applications:
* (a) running on a Xilinx device, or
* (b) that interact with a Xilinx device through a bus or interconnect.
*
* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
* IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
* FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
* XILINX  BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
* WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF
* OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
* SOFTWARE.
*
* Except as contained in this notice, the name of the Xilinx shall not be used
* in advertising or otherwise to promote the sale, use or other dealings in
* this Software without prior written authorization from Xilinx.
*
******************************************************************************/

/*
 * helloworld.c: simple test application
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq) is not initialized by this application, since
 * bootrom/bsp configures it to baud rate 115200
 *
 * ------------------------------------------------
 * | UART TYPE   BAUD RATE                        |
 * ------------------------------------------------
 *   uartns550   9600
 *   uartlite    Configurable only in HW design
 *   ps7_uart    115200 (configured by bootrom/bsp)
 */



#include "platform.h"
#include "xil_printf.h"
#include "xil_io.h"
#include "xil_types.h"
#include "sleep.h"

// ============================================================
// Object Tracker Base Address
// ============================================================

#define OBJECT_TRACKER_BASEADDR   0x43C00000U

// ============================================================
// Register Offsets
// ============================================================

#define CONTROL_REG              0x00U
#define STATUS_REG               0x04U
#define RED_THRESHOLD_REG        0x08U
#define GREEN_THRESHOLD_REG      0x0CU
#define BLUE_THRESHOLD_REG       0x10U
#define X_MIN_REG                0x14U
#define X_MAX_REG                0x18U
#define Y_MIN_REG                0x1CU
#define Y_MAX_REG                0x20U
#define X_CENTER_REG             0x24U
#define Y_CENTER_REG             0x28U
#define FRAME_COUNT_REG          0x2CU
#define COMMAND_REG              0x30U

// ============================================================
// CONTROL Register Masks
// ============================================================

#define TRACKER_EN_MASK          0x01U
#define OVERLAY_EN_MASK          0x02U

// ============================================================
// STATUS Register Masks
// ============================================================

#define OBJECT_VALID_MASK        0x01U
#define CENTER_VALID_MASK        0x02U
#define CONFIG_BUSY_MASK         0x04U
#define SNAPSHOT_BUSY_MASK       0x08U
#define SNAPSHOT_VALID_MASK      0x10U
#define PIXEL_READY_MASK         0x20U

// ============================================================
// COMMAND Register Masks
// ============================================================

#define APPLY_CONFIG_MASK        0x01U
#define CAPTURE_SNAPSHOT_MASK    0x02U

// ============================================================
// Timeout and Test Parameters
// ============================================================

#define CONFIG_TIMEOUT           5000U
#define SNAPSHOT_TIMEOUT         2000U
#define COLOR_TEST_DURATION      5U

// ============================================================
// Register Read and Write Functions
// ============================================================

u32 Tracker_ReadReg(u32 offset)
{
    return Xil_In32(OBJECT_TRACKER_BASEADDR + offset);
}

void Tracker_WriteReg(u32 offset, u32 data)
{
    Xil_Out32(OBJECT_TRACKER_BASEADDR + offset, data);
}

// ============================================================
// Wait for Pixel Domain Readiness
// ============================================================

void Wait_For_Pixel_Ready(void)
{
    xil_printf("Waiting for pixel domain...\r\n");

    while (!(Tracker_ReadReg(STATUS_REG) & PIXEL_READY_MASK))
    {
        sleep(1);
    }

    xil_printf("Pixel domain READY\r\n");
}

// ============================================================
// Apply Configuration
// ============================================================


int Apply_Configuration(void)
{
    u32 status;
    u32 timeout;
    u32 busy_seen = 0;

    status = Tracker_ReadReg(STATUS_REG);

    xil_printf("Initial STATUS: 0x%08X\r\n", status);

    // Verify pixel domain readiness
    if (!(status & PIXEL_READY_MASK))
    {
        xil_printf("ERROR: Pixel domain not ready\r\n");
        return -1;
    }

    // Verify configuration interface availability
    if (status & CONFIG_BUSY_MASK)
    {
        xil_printf("ERROR: Configuration interface busy\r\n");
        return -1;
    }

    xil_printf("Issuing configuration command...\r\n");

    // Request configuration transfer
    Tracker_WriteReg(COMMAND_REG, APPLY_CONFIG_MASK);

    // Poll immediately without UART printing
    for (timeout = 0; timeout < CONFIG_TIMEOUT; timeout++)
    {
        status = Tracker_ReadReg(STATUS_REG);

        if (!(status & PIXEL_READY_MASK))
        {
            xil_printf("ERROR: Pixel domain lost\r\n");
            return -1;
        }

        if (status & CONFIG_BUSY_MASK)
        {
            busy_seen = 1;
        }
        else if (busy_seen)
        {
            xil_printf("Configuration handshake complete\r\n");
            xil_printf("Final STATUS: 0x%08X\r\n", status);

            return 0;
        }

        usleep(1000);
    }

    xil_printf("Final STATUS: 0x%08X\r\n", status);

    if (!busy_seen)
    {
        xil_printf("ERROR: Configuration busy not observed\r\n");
    }
    else
    {
        xil_printf("ERROR: Configuration timeout\r\n");
    }

    return -1;
}

int Set_Tracker_Control(u8 tracker_en, u8 overlay_en)
{
    u32 control;

    control = ((u32)(overlay_en & 0x01U) << 1) |
               (tracker_en & 0x01U);

    Tracker_WriteReg(CONTROL_REG, control);

    xil_printf("\r\nCONTROL: 0x%08X\r\n",
               Tracker_ReadReg(CONTROL_REG));

    return Apply_Configuration();
}

// ============================================================
// Set RGB Color Thresholds
// ============================================================

int Set_Color_Thresholds(
    u8 r_min, u8 r_max,
    u8 g_min, u8 g_max,
    u8 b_min, u8 b_max)
{
    // Verify valid threshold ranges
    if ((r_min > r_max) ||
        (g_min > g_max) ||
        (b_min > b_max))
    {
        xil_printf("ERROR: Invalid thresholds\r\n");
        return -1;
    }

    // Check interface before modifying configuration
    u32 status = Tracker_ReadReg(STATUS_REG);

    if (!(status & PIXEL_READY_MASK) ||
         (status & CONFIG_BUSY_MASK))
    {
        xil_printf("ERROR: Configuration interface unavailable\r\n");
        return -1;
    }

    // Bits [7:0]  = Minimum threshold
    // Bits [15:8] = Maximum threshold

    Tracker_WriteReg(
        RED_THRESHOLD_REG,
        ((u32)r_max << 8) | r_min
    );

    Tracker_WriteReg(
        GREEN_THRESHOLD_REG,
        ((u32)g_max << 8) | g_min
    );

    Tracker_WriteReg(
        BLUE_THRESHOLD_REG,
        ((u32)b_max << 8) | b_min
    );

    // Display configured thresholds
    xil_printf("\r\nRGB Threshold Configuration:\r\n");

    xil_printf("Red:   %d - %d\r\n", r_min, r_max);
    xil_printf("Green: %d - %d\r\n", g_min, g_max);
    xil_printf("Blue:  %d - %d\r\n", b_min, b_max);

    xil_printf("\r\nThreshold Registers:\r\n");

    xil_printf("RED_THRESHOLD:   0x%08X\r\n",
               Tracker_ReadReg(RED_THRESHOLD_REG));

    xil_printf("GREEN_THRESHOLD: 0x%08X\r\n",
               Tracker_ReadReg(GREEN_THRESHOLD_REG));

    xil_printf("BLUE_THRESHOLD:  0x%08X\r\n",
               Tracker_ReadReg(BLUE_THRESHOLD_REG));

    // Transfer thresholds to pixel domain
    return Apply_Configuration();
}

// ============================================================
// Initialize Object Tracker
// ============================================================

int Initialize_Tracker(void)
{
    // Enable object tracking and overlay
    Tracker_WriteReg(
        CONTROL_REG,
        TRACKER_EN_MASK | OVERLAY_EN_MASK
    );

    xil_printf("CONTROL: 0x%08X\r\n",
               Tracker_ReadReg(CONTROL_REG));

    // Initialize default red thresholds
    return Set_Color_Thresholds(
        200, 255,
        0, 50,
        0, 50
    );
}

// ============================================================
// Capture Object Tracking Snapshot
// ============================================================

int Capture_Snapshot(void)
{
    u32 status;
    u32 timeout;
    u32 previous_frame;
    u32 previous_valid;
    u32 busy_seen = 0;

    status = Tracker_ReadReg(STATUS_REG);

    // Verify pixel domain readiness
    if (!(status & PIXEL_READY_MASK))
    {
        xil_printf("ERROR: Pixel domain not ready\r\n");
        return -1;
    }

    // Verify snapshot interface availability
    if (status & SNAPSHOT_BUSY_MASK)
    {
        xil_printf("ERROR: Snapshot interface busy\r\n");
        return -1;
    }

    // Save previous snapshot information
    previous_valid = status & SNAPSHOT_VALID_MASK;
    previous_frame = Tracker_ReadReg(FRAME_COUNT_REG);

    // Request a new snapshot
    Tracker_WriteReg(
        COMMAND_REG,
        CAPTURE_SNAPSHOT_MASK
    );

    // Wait for snapshot completion
    for (timeout = 0; timeout < SNAPSHOT_TIMEOUT; timeout++)
    {
        status = Tracker_ReadReg(STATUS_REG);

        if (!(status & PIXEL_READY_MASK))
        {
            xil_printf("ERROR: Pixel domain lost\r\n");
            return -1;
        }

        if (status & SNAPSHOT_BUSY_MASK)
        {
            busy_seen = 1;
        }

        // Verify snapshot completion and freshness
        if (!(status & SNAPSHOT_BUSY_MASK) &&
             (status & SNAPSHOT_VALID_MASK))
        {
            if (busy_seen ||
                !previous_valid ||
                Tracker_ReadReg(FRAME_COUNT_REG) != previous_frame)
            {
                return 0;
            }
        }

        usleep(1000);
    }

    xil_printf("ERROR: Snapshot timeout\r\n");

    return -1;
}

// ============================================================
// Print Object Tracking Snapshot
// ============================================================

void Print_Snapshot(void)
{
    u32 status;
    u32 frame_count;
    u32 object_valid;
    u32 center_valid;

    u32 x_min;
    u32 x_max;
    u32 y_min;
    u32 y_max;

    u32 x_center;
    u32 y_center;

    // Read snapshot registers
    status = Tracker_ReadReg(STATUS_REG);
    frame_count = Tracker_ReadReg(FRAME_COUNT_REG);

    object_valid = (status & OBJECT_VALID_MASK) != 0;
    center_valid = (status & CENTER_VALID_MASK) != 0;

    x_min = Tracker_ReadReg(X_MIN_REG);
    x_max = Tracker_ReadReg(X_MAX_REG);
    y_min = Tracker_ReadReg(Y_MIN_REG);
    y_max = Tracker_ReadReg(Y_MAX_REG);

    x_center = Tracker_ReadReg(X_CENTER_REG);
    y_center = Tracker_ReadReg(Y_CENTER_REG);

    // Display snapshot results
    xil_printf("\r\n================================\r\n");
    xil_printf("Object Tracking Snapshot\r\n");
    xil_printf("================================\r\n");

    xil_printf("STATUS:       0x%08X\r\n", status);
    xil_printf("Frame Count:  %u\r\n", frame_count);
    xil_printf("Object Valid: %d\r\n", object_valid);
    xil_printf("Center Valid: %d\r\n", center_valid);

    xil_printf("\r\nBounding Box:\r\n");

    xil_printf("X Min:        %d\r\n", x_min);
    xil_printf("X Max:        %d\r\n", x_max);
    xil_printf("Y Min:        %d\r\n", y_min);
    xil_printf("Y Max:        %d\r\n", y_max);

    xil_printf("\r\nObject Center:\r\n");

    xil_printf("X Center:     %d\r\n", x_center);
    xil_printf("Y Center:     %d\r\n", y_center);

    if (object_valid)
    {
        if ((x_max >= x_min) &&
            (y_max >= y_min))
        {
            xil_printf("\r\nObject Dimensions:\r\n");

            xil_printf("Width:        %d pixels\r\n",
                       x_max - x_min + 1);

            xil_printf("Height:       %d pixels\r\n",
                       y_max - y_min + 1);
        }
    }
    else
    {
        xil_printf("\r\nNo object detected\r\n");
    }
}

// ============================================================
// Monitor Object Tracking Results
// ============================================================

int Monitor_Tracking(u32 duration)
{
    // Allow new color configuration to produce fresh results
    usleep(50000);

    for (u32 i = 0; i < duration; i++)
    {
        if (!(Tracker_ReadReg(STATUS_REG) & PIXEL_READY_MASK))
        {
            xil_printf("ERROR: Pixel domain connection lost\r\n");
            return -1;
        }

        if (Capture_Snapshot() != 0)
        {
            return -1;
        }

        Print_Snapshot();

        sleep(1);
    }

    return 0;
}

// ============================================================
// Red Object Tracking Test
// ============================================================

int Track_Red(void)
{
    xil_printf("\r\n================================\r\n");
    xil_printf("Tracking RED Objects\r\n");
    xil_printf("================================\r\n");

    if (Set_Color_Thresholds(
        200, 255,
        0, 50,
        0, 50) != 0)
    {
        return -1;
    }

    return Monitor_Tracking(COLOR_TEST_DURATION);
}

// ============================================================
// Green Object Tracking Test
// ============================================================

int Track_Green(void)
{
    xil_printf("\r\n================================\r\n");
    xil_printf("Tracking GREEN Objects\r\n");
    xil_printf("================================\r\n");

    if (Set_Color_Thresholds(
        0, 50,
        200, 255,
        0, 50) != 0)
    {
        return -1;
    }

    return Monitor_Tracking(COLOR_TEST_DURATION);
}

// ============================================================
// Blue Object Tracking Test
// ============================================================

int Track_Blue(void)
{
    xil_printf("\r\n================================\r\n");
    xil_printf("Tracking BLUE Objects\r\n");
    xil_printf("================================\r\n");

    if (Set_Color_Thresholds(
        0, 50,
        0, 50,
        200, 255) != 0)
    {
        return -1;
    }

    return Monitor_Tracking(COLOR_TEST_DURATION);
}

// ============================================================
// Main Application
// ============================================================


int main(void)
{
    init_platform();

    xil_printf("\r\n================================\r\n");
    xil_printf("Object Tracker Enable Test\r\n");
    xil_printf("================================\r\n");

    Wait_For_Pixel_Ready();

    if (Initialize_Tracker() != 0)
    {
        xil_printf("ERROR: Initialization failed\r\n");
        return -1;
    }

    while (1)
    {
        // Test 1: Tracker and overlay enabled
        xil_printf("\r\nTEST 1: Tracker ON, Overlay ON\r\n");

        if (Set_Tracker_Control(1, 1) != 0)
            break;

        if (Monitor_Tracking(5) != 0)
            break;

        // Test 2: Tracker enabled, overlay disabled
        xil_printf("\r\nTEST 2: Tracker ON, Overlay OFF\r\n");

        if (Set_Tracker_Control(1, 0) != 0)
            break;

        if (Monitor_Tracking(5) != 0)
            break;

        // Test 3: Tracker and overlay disabled
        xil_printf("\r\nTEST 3: Tracker OFF, Overlay OFF\r\n");

        if (Set_Tracker_Control(0, 0) != 0)
            break;

        if (Monitor_Tracking(5) != 0)
            break;

        // Test 4: Tracker disabled, overlay enabled
        xil_printf("\r\nTEST 4: Tracker OFF, Overlay ON\r\n");

        if (Set_Tracker_Control(0, 1) != 0)
            break;

        if (Monitor_Tracking(5) != 0)
            break;
    }

    cleanup_platform();

    return -1;
}

