/*
 * main.c
 *
 *  Created on: Dec 7, 2026
 *      Author: gilst
 */

#include "platform.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xparameters.h"
#include "xuartps_hw.h"
#include "sleep.h"
#include "object_tracker.h"

#define UART_BASEADDR             STDIN_BASEADDRESS
#define MAX_INPUT_LENGTH          16U
#define TRACKING_INTERVAL_US      1000000U
#define TRACKING_POLL_US          10000U
#define CONFIG_SETTLING_US        50000U


static char UART_ReadChar(void)
{
    return (char)XUartPs_RecvByte(UART_BASEADDR);
}

static u8 UART_CharAvailable(void)
{
    return XUartPs_IsReceiveData(UART_BASEADDR) != 0;
}


static char To_Uppercase(char character)
{
    if ((character >= 'a') && (character <= 'z'))
    {
        character = character - 'a' + 'A';
    }

    return character;
}


static char UART_ReadCommand(void)
{
    char command;

    // Ignore Enter, spaces, and tab characters
    do
    {
        command = UART_ReadChar();

    } while ((command == '\r') ||
             (command == '\n') ||
             (command == ' ')  ||
             (command == '\t'));

    command = To_Uppercase(command);

    // Echo command to terminal
    xil_printf("%c\r\n", command);

    return command;
}


static int UART_ReadLine(char *buffer, u32 length)
{
    u32 index = 0;
    char character;
    u8 overflow = 0;

    if ((buffer == 0) || (length < 2U))
    {
        return -1;
    }

    while (1)
    {
        character = UART_ReadChar();

        // End of input
        if ((character == '\r') ||
            (character == '\n'))
        {
            // Ignore leftover line endings
            if ((index == 0U) && !overflow)
            {
                continue;
            }

            buffer[index] = '\0';

            xil_printf("\r\n");

            if (overflow)
            {
                return -1;
            }

            return 0;
        }

        // Handle Backspace and Delete
        if ((character == '\b') ||
            (character == 0x7F))
        {
            if (index > 0U)
            {
                index--;

                xil_printf("\b \b");
            }

            continue;
        }

        // Accept printable ASCII characters
        if ((character >= 32) &&
            (character <= 126))
        {
            if (index < (length - 1U))
            {
                buffer[index++] = character;

                xil_printf("%c", character);
            }
            else
            {
                overflow = 1;
            }
        }
    }
}

static u8 UART_ReadThreshold(const char *prompt)
{
    char buffer[MAX_INPUT_LENGTH];
    u32 value;
    u32 i;
    u8 valid;

    while (1)
    {
        xil_printf("%s", prompt);

        if (UART_ReadLine(buffer, sizeof(buffer)) != 0)
        {
            xil_printf("ERROR: Input too long\r\n");
            continue;
        }

        value = 0;
        valid = 1;

        // Convert ASCII decimal string to integer
        for (i = 0; buffer[i] != '\0'; i++)
        {
            if ((buffer[i] < '0') ||
                (buffer[i] > '9'))
            {
                valid = 0;
                break;
            }

            value = (value * 10U) + (u32)(buffer[i] - '0');

            if (value > 255U)
            {
                valid = 0;
                break;
            }
        }
        if (valid && (i > 0U))
        {
            return (u8)value;
        }
        xil_printf(
            "ERROR: Enter an integer from 0 to 255\r\n");
    }
}


static void Print_Menu(void)
{
    xil_printf("\r\n");
    xil_printf("========================================\r\n");
    xil_printf("       OBJECT TRACKER MAIN MENU\r\n");
    xil_printf("========================================\r\n");

    xil_printf("\r\nCOLOR SELECTION\r\n");
    xil_printf("[1] Track Red\r\n");
    xil_printf("[2] Track Green\r\n");
    xil_printf("[3] Track Blue\r\n");
    xil_printf("[4] Track Yellow\r\n");
    xil_printf("[5] Track Cyan\r\n");
    xil_printf("[6] Track Magenta\r\n");
    xil_printf("[7] Set Custom RGB Thresholds\r\n");

    xil_printf("\r\nTRACKER CONTROL\r\n");
    xil_printf("[8] Enable Tracker\r\n");
    xil_printf("[9] Disable Tracker\r\n");
    xil_printf("[A] Enable Overlay\r\n");
    xil_printf("[B] Disable Overlay\r\n");

    xil_printf("\r\nTRACKING RESULTS\r\n");
    xil_printf("[C] Capture Snapshot\r\n");
    xil_printf("[D] Continuous Tracking Results\r\n");

    xil_printf("\r\nSYSTEM CONTROL\r\n");
    xil_printf("[E] Display Current Configuration\r\n");
    xil_printf("[F] Restore Default Configuration\r\n");
    xil_printf("[G] Display Hardware Status\r\n");
    xil_printf("[R] Reconnect / Reapply Configuration\r\n");
    xil_printf("[M] Display Menu\r\n");
    xil_printf("[Q] Exit Application\r\n");

    xil_printf("\r\n");
    xil_printf("========================================\r\n");
}

static void Print_Result(int result)
{
    switch (result)
    {
        case TRACKER_SUCCESS:

            xil_printf("Operation successful\r\n");
            break;

        case TRACKER_ERROR:

            xil_printf("ERROR: General driver error\r\n");
            break;

        case TRACKER_TIMEOUT:

            xil_printf("ERROR: Operation timed out\r\n");
            break;

        case TRACKER_NOT_READY:

            xil_printf("ERROR: Pixel domain not ready\r\n");
            xil_printf("Check HDMI connection\r\n");
            break;

        case TRACKER_BUSY:

            xil_printf("ERROR: CDC interface busy\r\n");
            break;

        case TRACKER_INVALID_PARAM:

            xil_printf("ERROR: Invalid parameter\r\n");
            break;

        case TRACKER_UNCONFIRMED:

            xil_printf("WARNING: Transfer completion unconfirmed\r\n");
            xil_printf("Configuration may have been applied\r\n");
            break;

        default:

            xil_printf("ERROR: Unknown error (%d)\r\n", result);
            break;
    }
}

static void Display_Configuration(void)
{
    Tracker_Config config;
    int result;

    result = Tracker_GetConfig(&config);

    if (result == TRACKER_SUCCESS)
    {
        xil_printf("\r\nRequested AXI configuration:\r\n");
        Tracker_PrintConfig(&config);
    }
    else
    {
        Print_Result(result);
    }
}

static void Display_HardwareStatus(void)
{
    u32 status;

    status = Tracker_GetStatus();

    xil_printf("\r\n");
    xil_printf("========================================\r\n");
    xil_printf("HARDWARE STATUS\r\n");
    xil_printf("========================================\r\n");
    xil_printf("STATUS Register: 0x%08X\r\n", status);
    xil_printf("CONTROL Register: 0x%08X\r\n", Tracker_ReadReg(CONTROL_REG));
    xil_printf("\r\n");
    xil_printf("Pixel Ready: %d\r\n", (status & PIXEL_READY_MASK) != 0);
    xil_printf("Configuration Busy: %d\r\n",(status & CONFIG_BUSY_MASK) != 0);
    xil_printf("Snapshot Busy:%d\r\n",(status & SNAPSHOT_BUSY_MASK) != 0);
    xil_printf("Snapshot Valid:%d\r\n",(status & SNAPSHOT_VALID_MASK) != 0);
    xil_printf("Object Valid: %d\r\n",(status & OBJECT_VALID_MASK) != 0);
    xil_printf("Center Valid: %d\r\n",(status & CENTER_VALID_MASK) != 0);
    xil_printf("\r\n");
    xil_printf("RED_THRESHOLD: 0x%08X\r\n", Tracker_ReadReg(RED_THRESHOLD_REG));
    xil_printf("GREEN_THRESHOLD: 0x%08X\r\n", Tracker_ReadReg(GREEN_THRESHOLD_REG));
    xil_printf("BLUE_THRESHOLD:  0x%08X\r\n", Tracker_ReadReg(BLUE_THRESHOLD_REG));
    xil_printf("\r\nCaptured Frame Count: %u\r\n", Tracker_ReadReg(FRAME_COUNT_REG));
    xil_printf("========================================\r\n");
}

static int Set_CustomThresholds(void)
{
    Tracker_Thresholds thresholds;

    xil_printf("\r\n");
    xil_printf("========================================\r\n");
    xil_printf("        CUSTOM RGB THRESHOLDS\r\n");
    xil_printf("========================================\r\n");

    xil_printf("Enter values from 0 to 255\r\n\r\n");

    // Red threshold range
    do
    {
        thresholds.r_min =
            UART_ReadThreshold("Red Minimum:   ");

        thresholds.r_max =
            UART_ReadThreshold("Red Maximum:   ");

        if (thresholds.r_min > thresholds.r_max)
        {
            xil_printf(
                "ERROR: Red minimum exceeds maximum\r\n");
        }

    } while (thresholds.r_min > thresholds.r_max);

    // Green threshold range
    do
    {
        thresholds.g_min =
            UART_ReadThreshold("Green Minimum: ");

        thresholds.g_max =
            UART_ReadThreshold("Green Maximum: ");

        if (thresholds.g_min > thresholds.g_max)
        {
            xil_printf(
                "ERROR: Green minimum exceeds maximum\r\n");
        }

    } while (thresholds.g_min > thresholds.g_max);

    // Blue threshold range
    do
    {
        thresholds.b_min =
            UART_ReadThreshold("Blue Minimum:  ");

        thresholds.b_max =
            UART_ReadThreshold("Blue Maximum:  ");

        if (thresholds.b_min > thresholds.b_max)
        {
            xil_printf(
                "ERROR: Blue minimum exceeds maximum\r\n");
        }

    } while (thresholds.b_min > thresholds.b_max);

    xil_printf("\r\nApplying custom RGB thresholds...\r\n");

    return Tracker_SetThresholds(&thresholds);
}

static int Capture_SingleSnapshot(void)
{
    Tracker_Snapshot snapshot;
    int result;

    result = Tracker_CaptureSnapshot(&snapshot);

    if (result == TRACKER_SUCCESS)
    {
        Tracker_PrintSnapshot(&snapshot);
    }
    else
    {
        Print_Result(result);
    }

    return result;
}

static u8 Stop_CommandReceived(void)
{
    char character;

    while (UART_CharAvailable())
    {
        character = UART_ReadChar();
        character = To_Uppercase(character);

        if (character == 'Q')
        {
            return 1;
        }
    }

    return 0;
}

static void Continuous_Tracking(void)
{
    int result;
    u32 elapsed;

    xil_printf("\r\n");
    xil_printf("========================================\r\n");
    xil_printf("CONTINUOUS TRACKING MODE\r\n");
    xil_printf("========================================\r\n");

    xil_printf("Capturing approximately every second\r\n");
    xil_printf("Press Q to return to the main menu\r\n");

    while (1)
    {
        // Check for exit command
        if (Stop_CommandReceived())
        {
            break;
        }

        // Capture and display snapshot
        result = Capture_SingleSnapshot();

        if (result != TRACKER_SUCCESS)
        {
            xil_printf("Continuous tracking stopped\r\n");
            return;
        }

        // Wait approximately one second while checking UART
        for (elapsed = 0;
             elapsed < TRACKING_INTERVAL_US;
             elapsed += TRACKING_POLL_US)
        {
            if (Stop_CommandReceived())
            {
                xil_printf("\r\nContinuous tracking stopped\r\n");
                return;
            }

            usleep(TRACKING_POLL_US);
        }
    }

    xil_printf("\r\nContinuous tracking stopped\r\n");
}

static int Recover_Tracker(void)
{
    Tracker_Config config;
    int result;

    // Save requested configuration from AXI registers
    result = Tracker_GetConfig(&config);

    if (result != TRACKER_SUCCESS)
    {
        return result;
    }

    xil_printf("\r\nWaiting for pixel domain...\r\n");

    result = Tracker_WaitForReady();

    if (result != TRACKER_SUCCESS)
    {
        xil_printf("Reconnect HDMI and try again\r\n");
        return result;
    }

    xil_printf("Pixel domain READY\r\n");
    xil_printf("Reapplying configuration...\r\n");

    // Restore requested configuration to pixel domain
    result = Tracker_SetConfig(&config);

    if (result == TRACKER_SUCCESS)
    {
        usleep(CONFIG_SETTLING_US);
    }

    return result;
}

static void Handle_ConfigResult(int result)
{
    Print_Result(result);

    if (result == TRACKER_SUCCESS)
    {
        // Allow new tracking configuration to process frames
        usleep(CONFIG_SETTLING_US);

        Display_Configuration();
    }
}

int main(void)
{
    char command;
    int result;

    init_platform();

    xil_printf("\r\nWaiting for pixel domain...\r\n");

    result = Tracker_Initialize();

    if (result == TRACKER_SUCCESS)
    {
        xil_printf("Object tracker initialized\r\n");

        usleep(CONFIG_SETTLING_US);

        Display_Configuration();
    }
    else
    {
        Print_Result(result);

        xil_printf("\r\nInitialization incomplete\r\n");
        xil_printf("Reconnect HDMI if necessary\r\n");
        xil_printf("Use F to restore default configuration\r\n");
        xil_printf("Or use R to reapply current configuration\r\n");
    }


    Print_Menu();

    while (1)
    {
        xil_printf("\r\nEnter Command: ");
        command = UART_ReadCommand();

        switch (command)
        {

            case '1':
            {
                xil_printf("\r\nSelecting RED objects...\r\n");
                result = Tracker_SetRed();
                Handle_ConfigResult(result);
                break;
            }

            case '2':
            {
                xil_printf("\r\nSelecting GREEN objects...\r\n");
                result = Tracker_SetGreen();
                Handle_ConfigResult(result);
                break;
            }

            case '3':
            {
                xil_printf("\r\nSelecting BLUE objects...\r\n");
                result = Tracker_SetBlue();
                Handle_ConfigResult(result);
                break;
            }

            case '4':
            {
                xil_printf("\r\nSelecting YELLOW objects...\r\n");
                result = Tracker_SetYellow();
                Handle_ConfigResult(result);
                break;
            }

            case '5':
            {
                xil_printf("\r\nSelecting CYAN objects...\r\n");
                result = Tracker_SetCyan();
                Handle_ConfigResult(result);
                break;
            }

            case '6':
            {
                xil_printf("\r\nSelecting MAGENTA objects...\r\n");
                result = Tracker_SetMagenta();
                Handle_ConfigResult(result);
                break;
            }

            case '7':
            {
                result = Set_CustomThresholds();
                Handle_ConfigResult(result);
                break;
            }

            case '8':
            {
                xil_printf("\r\nEnabling tracker...\r\n");
                result = Tracker_Enable();
                Handle_ConfigResult(result);
                break;
            }

            case '9':
            {
                xil_printf("\r\nDisabling tracker...\r\n");
                result = Tracker_Disable();
                Handle_ConfigResult(result);
                break;
            }

            case 'A':
            {
                xil_printf("\r\nEnabling overlay...\r\n");
                result = Tracker_EnableOverlay();
                Handle_ConfigResult(result);
                break;
            }

            case 'B':
            {
                xil_printf("\r\nDisabling overlay...\r\n");
                result = Tracker_DisableOverlay();
                Handle_ConfigResult(result);
                break;
            }


            case 'C':
            {
                xil_printf("\r\nCapturing snapshot...\r\n");
                Capture_SingleSnapshot();
                break;
            }


            case 'D':
            {
                Continuous_Tracking();
                break;
            }

            case 'E':
            {
                Display_Configuration();
                break;
            }

            case 'F':
            {
                xil_printf("\r\nRestoring default configuration...\r\n");
                result = Tracker_RestoreDefaults();
                Handle_ConfigResult(result);
                break;
            }

            case 'G':
            {
                Display_HardwareStatus();
                break;
            }


            case 'R':
            {
                result = Recover_Tracker();
                Handle_ConfigResult(result);
                break;
            }


            case 'M':
            {
                Print_Menu();
                break;
            }


            case 'Q':
            {
                xil_printf("\r\nExiting application...\r\n");
                cleanup_platform();
                return 0;
            }

            default:
            {
                xil_printf("ERROR: Invalid command\r\n");
                xil_printf("Press M to display menu\r\n");
                break;
            }
        }
    }
}

