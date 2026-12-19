
#ifndef OBJECT_TRACKER_CONTROLLER_H
#define OBJECT_TRACKER_CONTROLLER_H


/****************** Include Files ********************/
#include "xil_types.h"
#include "xstatus.h"

#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG0_OFFSET 0
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG1_OFFSET 4
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG2_OFFSET 8
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG3_OFFSET 12
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG4_OFFSET 16
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG5_OFFSET 20
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG6_OFFSET 24
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG7_OFFSET 28
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG8_OFFSET 32
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG9_OFFSET 36
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG10_OFFSET 40
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG11_OFFSET 44
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG12_OFFSET 48
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG13_OFFSET 52
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG14_OFFSET 56
#define OBJECT_TRACKER_CONTROLLER_S00_AXI_SLV_REG15_OFFSET 60


/**************************** Type Definitions *****************************/
/**
 *
 * Write a value to a OBJECT_TRACKER_CONTROLLER register. A 32 bit write is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is written.
 *
 * @param   BaseAddress is the base address of the OBJECT_TRACKER_CONTROLLERdevice.
 * @param   RegOffset is the register offset from the base to write to.
 * @param   Data is the data written to the register.
 *
 * @return  None.
 *
 * @note
 * C-style signature:
 * 	void OBJECT_TRACKER_CONTROLLER_mWriteReg(u32 BaseAddress, unsigned RegOffset, u32 Data)
 *
 */
#define OBJECT_TRACKER_CONTROLLER_mWriteReg(BaseAddress, RegOffset, Data) \
  	Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))

/**
 *
 * Read a value from a OBJECT_TRACKER_CONTROLLER register. A 32 bit read is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is read from the register. The most significant data
 * will be read as 0.
 *
 * @param   BaseAddress is the base address of the OBJECT_TRACKER_CONTROLLER device.
 * @param   RegOffset is the register offset from the base to write to.
 *
 * @return  Data is the data from the register.
 *
 * @note
 * C-style signature:
 * 	u32 OBJECT_TRACKER_CONTROLLER_mReadReg(u32 BaseAddress, unsigned RegOffset)
 *
 */
#define OBJECT_TRACKER_CONTROLLER_mReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))

/************************** Function Prototypes ****************************/
/**
 *
 * Run a self-test on the driver/device. Note this may be a destructive test if
 * resets of the device are performed.
 *
 * If the hardware system is not built correctly, this function may never
 * return to the caller.
 *
 * @param   baseaddr_p is the base address of the OBJECT_TRACKER_CONTROLLER instance to be worked on.
 *
 * @return
 *
 *    - XST_SUCCESS   if all self-test code passed
 *    - XST_FAILURE   if any self-test code failed
 *
 * @note    Caching must be turned off for this function to work.
 * @note    Self test may fail if data memory and device are not on the same bus.
 *
 */
XStatus OBJECT_TRACKER_CONTROLLER_Reg_SelfTest(void * baseaddr_p);

#endif // OBJECT_TRACKER_CONTROLLER_H
