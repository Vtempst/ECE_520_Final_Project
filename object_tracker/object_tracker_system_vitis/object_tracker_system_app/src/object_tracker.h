/*
 * object_tracker.h
 *
 *  Created on: Dec 7, 2026
 *      Author: gilst
 */


#ifndef OBJECT_TRACKER_H_
#define OBJECT_TRACKER_H_

#include "xil_types.h"


#define OBJECT_TRACKER_BASEADDR     0x43C00000U

#define CONTROL_REG                 0x00U
#define STATUS_REG                  0x04U
#define RED_THRESHOLD_REG           0x08U
#define GREEN_THRESHOLD_REG         0x0CU
#define BLUE_THRESHOLD_REG          0x10U
#define X_MIN_REG                   0x14U
#define X_MAX_REG                   0x18U
#define Y_MIN_REG                   0x1CU
#define Y_MAX_REG                   0x20U
#define X_CENTER_REG                0x24U
#define Y_CENTER_REG                0x28U
#define FRAME_COUNT_REG             0x2CU
#define COMMAND_REG                 0x30U

#define TRACKER_EN_MASK             0x01U
#define OVERLAY_EN_MASK             0x02U

#define OBJECT_VALID_MASK           0x01U
#define CENTER_VALID_MASK           0x02U
#define CONFIG_BUSY_MASK            0x04U
#define SNAPSHOT_BUSY_MASK          0x08U
#define SNAPSHOT_VALID_MASK         0x10U
#define PIXEL_READY_MASK            0x20U

#define APPLY_CONFIG_MASK           0x01U
#define CAPTURE_SNAPSHOT_MASK       0x02U

#define THRESHOLD_MIN_MASK          0x000000FFU
#define THRESHOLD_MAX_MASK          0x0000FF00U
#define THRESHOLD_MAX_SHIFT         8U

#define DEFAULT_R_MIN               200U
#define DEFAULT_R_MAX               255U

#define DEFAULT_G_MIN               0U
#define DEFAULT_G_MAX               50U

#define DEFAULT_B_MIN               0U
#define DEFAULT_B_MAX               50U

#define TRACKER_H_ACTIVE            1280U
#define TRACKER_V_ACTIVE            720U

#define CONFIG_TIMEOUT              5000U
#define SNAPSHOT_TIMEOUT            2000U
#define PIXEL_READY_TIMEOUT         10000U
#define POLL_INTERVAL_US            1000U

#define TRACKER_SUCCESS              0
#define TRACKER_ERROR               -1
#define TRACKER_TIMEOUT             -2
#define TRACKER_NOT_READY           -3
#define TRACKER_BUSY                -4
#define TRACKER_INVALID_PARAM       -5
#define TRACKER_UNCONFIRMED         -6

typedef struct
{
    uint8_t r_min;
    uint8_t r_max;

    uint8_t g_min;
    uint8_t g_max;

    uint8_t b_min;
    uint8_t b_max;

} Tracker_Thresholds;

typedef struct
{
    uint8_t tracker_en;
    uint8_t overlay_en;

    Tracker_Thresholds thresholds;

} Tracker_Config;

typedef struct
{
    uint32_t frame_count;

    uint8_t snapshot_valid;
    uint8_t object_valid;
    uint8_t center_valid;

    uint16_t x_min;
    uint16_t x_max;

    uint16_t y_min;
    uint16_t y_max;

    uint16_t x_center;
    uint16_t y_center;

    uint16_t width;
    uint16_t height;

} Tracker_Snapshot;

uint32_t Tracker_ReadReg(uint32_t offset);

void Tracker_WriteReg(uint32_t offset, uint32_t data);

uint32_t Tracker_GetStatus(void);
uint8_t Tracker_IsReady(void);
uint8_t Tracker_IsConfigBusy(void);
uint8_t Tracker_IsSnapshotBusy(void);
int Tracker_WaitForReady(void);

int Tracker_Initialize(void);
int Tracker_ApplyConfig(void);
int Tracker_SetThresholds(const Tracker_Thresholds *thresholds);
int Tracker_SetControl(uint8_t tracker_en, uint8_t overlay_en);
int Tracker_SetConfig(const Tracker_Config *config);
int Tracker_GetConfig(Tracker_Config *config);

int Tracker_RestoreDefaults(void);

int Tracker_Enable(void);
int Tracker_Disable(void);
int Tracker_EnableOverlay(void);
int Tracker_DisableOverlay(void);

int Tracker_SetRed(void);
int Tracker_SetGreen(void);
int Tracker_SetBlue(void);
int Tracker_SetYellow(void);
int Tracker_SetCyan(void);
int Tracker_SetMagenta(void);

int Tracker_CaptureSnapshot();
void Tracker_PrintConfig(const Tracker_Config *config);
void Tracker_PrintSnapshot(const Tracker_Snapshot *snapshot);

#endif // OBJECT_TRACKER_H_

