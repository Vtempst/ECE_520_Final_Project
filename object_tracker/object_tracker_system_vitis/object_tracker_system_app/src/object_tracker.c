/*
 * object_tracker.c
 *
 *  Created on: Dec 7, 2026
 *      Author: gilst
 */

#include "object_tracker.h"
#include "xil_io.h"
#include "xil_printf.h"
#include "sleep.h"
#include <stddef.h>

uint32_t Tracker_ReadReg(uint32_t offset)
{
    return Xil_In32(OBJECT_TRACKER_BASEADDR + offset);
}

void Tracker_WriteReg(uint32_t offset, uint32_t data)
{
    Xil_Out32(OBJECT_TRACKER_BASEADDR + offset, data);
}

uint32_t Tracker_GetStatus(void)
{
    return Tracker_ReadReg(STATUS_REG);
}

uint8_t Tracker_IsReady(void)
{
    return (Tracker_GetStatus() & PIXEL_READY_MASK) != 0;
}

uint8_t Tracker_IsConfigBusy(void)
{
    return (Tracker_GetStatus() & CONFIG_BUSY_MASK) != 0;
}

uint8_t Tracker_IsSnapshotBusy(void)
{
    return (Tracker_GetStatus() & SNAPSHOT_BUSY_MASK) != 0;
}

int Tracker_WaitForReady(void)
{
    uint32_t timeout;

    for (timeout = 0; timeout < PIXEL_READY_TIMEOUT; timeout++)
    {
        if (Tracker_IsReady())
        {
            return TRACKER_SUCCESS;
        }
        usleep(POLL_INTERVAL_US);
    }

    return TRACKER_TIMEOUT;
}

int Tracker_ApplyConfig(void)
{
    uint32_t status;
    uint32_t timeout;
    uint8_t busy_seen = 0;

    status = Tracker_GetStatus();

    // Verify pixel domain readiness
    if (!(status & PIXEL_READY_MASK))
    {
        return TRACKER_NOT_READY;
    }

    // Verify configuration interface availability
    if (status & CONFIG_BUSY_MASK)
    {
        return TRACKER_BUSY;
    }

    // Request configuration transfer
    Tracker_WriteReg(COMMAND_REG, APPLY_CONFIG_MASK);

    // Poll immediately without UART printing
    for (timeout = 0; timeout < CONFIG_TIMEOUT; timeout++)
    {
        status = Tracker_GetStatus();

        // Check for loss of pixel domain
        if (!(status & PIXEL_READY_MASK))
        {
            return TRACKER_NOT_READY;
        }

        // Observe configuration busy
        if (status & CONFIG_BUSY_MASK)
        {
            busy_seen = 1;
        }
        else if (busy_seen)
        {
            return TRACKER_SUCCESS;
        }

        usleep(POLL_INTERVAL_US);
    }

    // Distinguish a missed busy assertion from a timeout
    if (!busy_seen)
    {
        return TRACKER_UNCONFIRMED;
    }

    return TRACKER_TIMEOUT;
}

static int Tracker_CheckConfigReady(void)
{
    uint32_t status = Tracker_GetStatus();

    if (!(status & PIXEL_READY_MASK))
    {
        return TRACKER_NOT_READY;
    }

    if (status & CONFIG_BUSY_MASK)
    {
        return TRACKER_BUSY;
    }

    return TRACKER_SUCCESS;
}

static int Tracker_ValidateThresholds(
    const Tracker_Thresholds *thresholds)
{
    if (thresholds == NULL)
    {
        return TRACKER_INVALID_PARAM;
    }

    if ((thresholds->r_min > thresholds->r_max) ||
        (thresholds->g_min > thresholds->g_max) ||
        (thresholds->b_min > thresholds->b_max))
    {
        return TRACKER_INVALID_PARAM;
    }

    return TRACKER_SUCCESS;
}

static uint32_t Tracker_PackThreshold(uint8_t min, uint8_t max)
{
    return ((uint32_t)max << THRESHOLD_MAX_SHIFT) | (uint32_t)min;
}

static void Tracker_WriteThresholds(const Tracker_Thresholds *thresholds)
{
    Tracker_WriteReg(RED_THRESHOLD_REG, Tracker_PackThreshold(thresholds->r_min, thresholds->r_max));

    Tracker_WriteReg(GREEN_THRESHOLD_REG, Tracker_PackThreshold(thresholds->g_min, thresholds->g_max));

    Tracker_WriteReg(
        BLUE_THRESHOLD_REG, Tracker_PackThreshold(thresholds->b_min, thresholds->b_max));
}

int Tracker_SetThresholds(
    const Tracker_Thresholds *thresholds)
{
    int result;

    // Validate threshold ranges
    result = Tracker_ValidateThresholds(thresholds);

    if (result != TRACKER_SUCCESS)
    {
        return result;
    }

    // Verify configuration interface
    result = Tracker_CheckConfigReady();

    if (result != TRACKER_SUCCESS)
    {
        return result;
    }

    // Write RGB threshold registers
    Tracker_WriteThresholds(thresholds);

    // Transfer configuration to pixel domain
    return Tracker_ApplyConfig();
}


int Tracker_SetControl(uint8_t tracker_en, uint8_t overlay_en)
{
    uint32_t control;
    int result;

    // Validate enable values
    if ((tracker_en > 1U) || (overlay_en > 1U))
    {
        return TRACKER_INVALID_PARAM;
    }

    result = Tracker_CheckConfigReady();

    if (result != TRACKER_SUCCESS)
    {
        return result;
    }

    // Pack CONTROL register
    control = ((uint32_t)overlay_en << 1) |
               (uint32_t)tracker_en;

    Tracker_WriteReg(CONTROL_REG, control);

    return Tracker_ApplyConfig();
}

int Tracker_SetConfig(const Tracker_Config *config)
{
    uint32_t control;
    int result;

    if (config == NULL)
    {
        return TRACKER_INVALID_PARAM;
    }

    // Validate control bits
    if ((config->tracker_en > 1U) ||
        (config->overlay_en > 1U))
    {
        return TRACKER_INVALID_PARAM;
    }

    // Validate RGB threshold ranges
    result = Tracker_ValidateThresholds(
        &config->thresholds);

    if (result != TRACKER_SUCCESS)
    {
        return result;
    }

    result = Tracker_CheckConfigReady();

    if (result != TRACKER_SUCCESS)
    {
        return result;
    }

    // Pack and write CONTROL register
    control = ((uint32_t)config->overlay_en << 1) |
               (uint32_t)config->tracker_en;

    Tracker_WriteReg(CONTROL_REG, control);

    // Write RGB threshold registers
    Tracker_WriteThresholds(&config->thresholds);

    // Apply all configuration registers together
    return Tracker_ApplyConfig();
}

int Tracker_GetConfig(Tracker_Config *config)
{
    uint32_t control;
    uint32_t red;
    uint32_t green;
    uint32_t blue;

    if (config == NULL)
    {
        return TRACKER_INVALID_PARAM;
    }

    // Read AXI configuration registers
    control = Tracker_ReadReg(CONTROL_REG);
    red = Tracker_ReadReg(RED_THRESHOLD_REG);
    green = Tracker_ReadReg(GREEN_THRESHOLD_REG);
    blue = Tracker_ReadReg(BLUE_THRESHOLD_REG);

    // Extract CONTROL register bits
    config->tracker_en = (control & TRACKER_EN_MASK) != 0;
    config->overlay_en = (control & OVERLAY_EN_MASK) != 0;

    // Extract red thresholds
    config->thresholds.r_min = (uint8_t)(red & THRESHOLD_MIN_MASK);
    config->thresholds.r_max = (uint8_t)((red & THRESHOLD_MAX_MASK) >> THRESHOLD_MAX_SHIFT);

    // Extract green thresholds
    config->thresholds.g_min = (uint8_t)(green & THRESHOLD_MIN_MASK);
    config->thresholds.g_max = (uint8_t)((green & THRESHOLD_MAX_MASK) >> THRESHOLD_MAX_SHIFT);

    // Extract blue thresholds
    config->thresholds.b_min = (uint8_t)(blue & THRESHOLD_MIN_MASK);
    config->thresholds.b_max = (uint8_t)((blue & THRESHOLD_MAX_MASK) >> THRESHOLD_MAX_SHIFT);

    return TRACKER_SUCCESS;
}

int Tracker_RestoreDefaults(void)
{
    Tracker_Config config = {
        .tracker_en = 1,
        .overlay_en = 1,

        .thresholds = {
            .r_min = DEFAULT_R_MIN,
            .r_max = DEFAULT_R_MAX,
            .g_min = DEFAULT_G_MIN,
            .g_max = DEFAULT_G_MAX,
            .b_min = DEFAULT_B_MIN,
            .b_max = DEFAULT_B_MAX
        }
    };

    return Tracker_SetConfig(&config);
}

int Tracker_Initialize(void)
{
    int result;

    // Wait for pixel clock and CDC readiness
    result = Tracker_WaitForReady();

    if (result != TRACKER_SUCCESS)
    {
        return result;
    }

    // Enable tracker and overlay with default red thresholds
    return Tracker_RestoreDefaults();
}

int Tracker_Enable(void)
{
    uint32_t control = Tracker_ReadReg(CONTROL_REG);

    uint8_t overlay_en = (control & OVERLAY_EN_MASK) != 0;

    return Tracker_SetControl(1, overlay_en);
}

int Tracker_Disable(void)
{
    uint32_t control = Tracker_ReadReg(CONTROL_REG);

    uint8_t overlay_en =
        (control & OVERLAY_EN_MASK) != 0;

    return Tracker_SetControl(0, overlay_en);
}

int Tracker_EnableOverlay(void)
{
    uint32_t control = Tracker_ReadReg(CONTROL_REG);

    uint8_t tracker_en =
        (control & TRACKER_EN_MASK) != 0;

    return Tracker_SetControl(tracker_en, 1);
}

int Tracker_DisableOverlay(void)
{
    uint32_t control = Tracker_ReadReg(CONTROL_REG);

    uint8_t tracker_en =
        (control & TRACKER_EN_MASK) != 0;

    return Tracker_SetControl(tracker_en, 0);
}

int Tracker_SetRed(void)
{
    const Tracker_Thresholds thresholds = {
        .r_min = 200,
        .r_max = 255,
        .g_min = 0,
        .g_max = 50,
        .b_min = 0,
        .b_max = 50
    };

    return Tracker_SetThresholds(&thresholds);
}

int Tracker_SetGreen(void)
{
    const Tracker_Thresholds thresholds = {
        .r_min = 0,
        .r_max = 50,
        .g_min = 200,
        .g_max = 255,
        .b_min = 0,
        .b_max = 50
    };

    return Tracker_SetThresholds(&thresholds);
}

int Tracker_SetBlue(void)
{
    const Tracker_Thresholds thresholds = {
        .r_min = 0,
        .r_max = 50,
        .g_min = 0,
        .g_max = 50,
        .b_min = 200,
        .b_max = 255
    };

    return Tracker_SetThresholds(&thresholds);
}


int Tracker_SetYellow(void)
{
    const Tracker_Thresholds thresholds = {
        .r_min = 200,
        .r_max = 255,
        .g_min = 200,
        .g_max = 255,
        .b_min = 0,
        .b_max = 50
    };

    return Tracker_SetThresholds(&thresholds);
}

int Tracker_SetCyan(void)
{
    const Tracker_Thresholds thresholds = {
        .r_min = 0,
        .r_max = 50,
        .g_min = 200,
        .g_max = 255,
        .b_min = 200,
        .b_max = 255
    };

    return Tracker_SetThresholds(&thresholds);
}

int Tracker_SetMagenta(void)
{
    const Tracker_Thresholds thresholds = {
        .r_min = 200,
        .r_max = 255,
        .g_min = 0,
        .g_max = 50,
        .b_min = 200,
        .b_max = 255
    };

    return Tracker_SetThresholds(&thresholds);
}

static int Tracker_ReadSnapshot(Tracker_Snapshot *snapshot)
{
    uint32_t status;
    uint32_t final_status;
    uint32_t final_frame;

    status = Tracker_GetStatus();

    if (!(status & PIXEL_READY_MASK))
    {
        return TRACKER_NOT_READY;
    }

    if (status & SNAPSHOT_BUSY_MASK)
    {
        return TRACKER_BUSY;
    }

    if (!(status & SNAPSHOT_VALID_MASK))
    {
        return TRACKER_ERROR;
    }

    // Extract snapshot status
    snapshot->snapshot_valid = (status & SNAPSHOT_VALID_MASK) != 0;
    snapshot->object_valid = (status & OBJECT_VALID_MASK) != 0;
    snapshot->center_valid = (status & CENTER_VALID_MASK) != 0;

    // Read frame count
    snapshot->frame_count = Tracker_ReadReg(FRAME_COUNT_REG);

    // Read bounding box coordinates
    snapshot->x_min = (uint16_t)Tracker_ReadReg(X_MIN_REG);
    snapshot->x_max = (uint16_t)Tracker_ReadReg(X_MAX_REG);

    snapshot->y_min = (uint16_t)Tracker_ReadReg(Y_MIN_REG);

    snapshot->y_max = (uint16_t)Tracker_ReadReg(Y_MAX_REG);

    // Read center coordinates
    snapshot->x_center = (uint16_t)Tracker_ReadReg(X_CENTER_REG);

    snapshot->y_center = (uint16_t)Tracker_ReadReg(Y_CENTER_REG);

    // Verify snapshot remains valid during readback
    final_frame = Tracker_ReadReg(FRAME_COUNT_REG);
    final_status = Tracker_GetStatus();

    if (!(final_status & PIXEL_READY_MASK))
    {
        snapshot->snapshot_valid = 0;
        return TRACKER_NOT_READY;
    }

    if (!(final_status & SNAPSHOT_VALID_MASK) ||
         (final_status & SNAPSHOT_BUSY_MASK) ||
         (final_frame != snapshot->frame_count) ||
         ((status ^ final_status) &
          (OBJECT_VALID_MASK | CENTER_VALID_MASK)))
    {
        snapshot->snapshot_valid = 0;
        return TRACKER_ERROR;
    }

    snapshot->width = 0;
    snapshot->height = 0;

    // Calculate bounding box dimensions
    if (snapshot->object_valid)
    {
        // Validate coordinate ordering and bounds
        if ((snapshot->x_max < snapshot->x_min) ||
            (snapshot->y_max < snapshot->y_min) ||
            (snapshot->x_max >= TRACKER_H_ACTIVE) ||
            (snapshot->y_max >= TRACKER_V_ACTIVE))
        {
            snapshot->snapshot_valid = 0;
            return TRACKER_ERROR;
        }

        snapshot->width = snapshot->x_max - snapshot->x_min + 1U;

        snapshot->height = snapshot->y_max - snapshot->y_min + 1U;
    }

    return TRACKER_SUCCESS;
}

int Tracker_CaptureSnapshot(Tracker_Snapshot *snapshot)
{
    uint32_t status;
    uint32_t timeout;
    uint32_t previous_frame;
    uint8_t previous_valid;
    uint8_t busy_seen = 0;

    if (snapshot == NULL)
    {
        return TRACKER_INVALID_PARAM;
    }

    // Clear previous software snapshot contents
    *snapshot = (Tracker_Snapshot){0};

    status = Tracker_GetStatus();

    // Verify pixel domain readiness
    if (!(status & PIXEL_READY_MASK))
    {
        return TRACKER_NOT_READY;
    }

    // Verify snapshot interface availability
    if (status & SNAPSHOT_BUSY_MASK)
    {
        return TRACKER_BUSY;
    }

    // Avoid capturing while configuration is being applied
    if (status & CONFIG_BUSY_MASK)
    {
        return TRACKER_BUSY;
    }

    // Save previous snapshot information
    previous_valid =
        (status & SNAPSHOT_VALID_MASK) != 0;

    previous_frame =
        Tracker_ReadReg(FRAME_COUNT_REG);

    // Request a fresh snapshot
    Tracker_WriteReg(
        COMMAND_REG,
        CAPTURE_SNAPSHOT_MASK);

    // Wait for snapshot handshake completion
    for (timeout = 0; timeout < SNAPSHOT_TIMEOUT; timeout++)
    {
        status = Tracker_GetStatus();

        if (!(status & PIXEL_READY_MASK))
        {
            return TRACKER_NOT_READY;
        }

        if (status & SNAPSHOT_BUSY_MASK)
        {
            busy_seen = 1;
        }

        // Check completion and snapshot freshness
        if (!(status & SNAPSHOT_BUSY_MASK) &&
             (status & SNAPSHOT_VALID_MASK))
        {
            if (busy_seen ||
                !previous_valid ||
                (Tracker_ReadReg(FRAME_COUNT_REG) !=
                 previous_frame))
            {
                return Tracker_ReadSnapshot(snapshot);
            }
        }

        usleep(POLL_INTERVAL_US);
    }

    if (!busy_seen)
    {
        return TRACKER_UNCONFIRMED;
    }

    return TRACKER_TIMEOUT;
}

void Tracker_PrintConfig(const Tracker_Config *config)
{
    if (config == NULL)
    {
        xil_printf("ERROR: Invalid configuration\r\n");
        return;
    }

    xil_printf("\r\n================================\r\n");
    xil_printf("Object Tracker Configuration\r\n");
    xil_printf("================================\r\n");

    if (config->tracker_en)
    {
        xil_printf("Tracker: ENABLED\r\n");
    }
    else
    {
        xil_printf("Tracker: DISABLED\r\n");
    }

    if (config->overlay_en)
    {
        xil_printf("Overlay: ENABLED\r\n");
    }
    else
    {
        xil_printf("Overlay: DISABLED\r\n");
    }

    xil_printf("\r\nRGB Thresholds:\r\n");
    xil_printf("Red:   %d - %d\r\n", config->thresholds.r_min, config->thresholds.r_max);
    xil_printf("Green: %d - %d\r\n", config->thresholds.g_min, config->thresholds.g_max);
    xil_printf("Blue:  %d - %d\r\n", config->thresholds.b_min, config->thresholds.b_max);
}

void Tracker_PrintSnapshot(
    const Tracker_Snapshot *snapshot)
{
    if (snapshot == NULL)
    {
        xil_printf("ERROR: Invalid snapshot\r\n");
        return;
    }

    if (!snapshot->snapshot_valid)
    {
        xil_printf("ERROR: Snapshot not valid\r\n");
        return;
    }

    xil_printf("\r\n================================\r\n");
    xil_printf("Object Tracking Snapshot\r\n");
    xil_printf("================================\r\n");

    xil_printf("Frame Count: %u\r\n", snapshot->frame_count);
    xil_printf("Snapshot Valid: %d\r\n", snapshot->snapshot_valid);
    xil_printf("Object Valid: %d\r\n", snapshot->object_valid);
    xil_printf("Center Valid: %d\r\n", snapshot->center_valid);

    if (!snapshot->object_valid)
    {
        xil_printf("\r\nNo object detected\r\n");
        return;
    }

    xil_printf("\r\nBounding Box:\r\n");

    xil_printf("X Min: %d\r\n", snapshot->x_min);
    xil_printf("X Max: %d\r\n", snapshot->x_max);
    xil_printf("Y Min: %d\r\n", snapshot->y_min);
    xil_printf("Y Max: %d\r\n", snapshot->y_max);

    if (snapshot->center_valid)
    {
        xil_printf("\r\nObject Center:\r\n");
        xil_printf("X Center: %d\r\n", snapshot->x_center);
        xil_printf("Y Center: %d\r\n",snapshot->y_center);
    }

    xil_printf("\r\nObject Dimensions:\r\n");
    xil_printf("Width: %d pixels\r\n", snapshot->width);
    xil_printf("Height: %d pixels\r\n", snapshot->height);
}


