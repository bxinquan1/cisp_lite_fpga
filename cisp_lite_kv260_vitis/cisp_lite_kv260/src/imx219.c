#include "stdio.h"
#include "sleep.h"
#include <xiic.h>
#include <xparameters.h>
#include <xil_exception.h>
#include "sys_intc.h"

#define IMX219_SENSOR_ADDR						(0x10)
#define IMX219_SENSOR_ID                        (0x0219)

#define IMX219_REG_MODE_SELECT		0x0100
#define IMX219_MODE_STANDBY		    0x00
#define IMX219_MODE_STREAMING		0x01


static const unsigned mode_3280x2464_regs[][2] = {
	{0x0100, 0x00},
	{0x30eb, 0x0c},
	{0x30eb, 0x05},
	{0x300a, 0xff},
	{0x300b, 0xff},
	{0x30eb, 0x05},
	{0x30eb, 0x09},
	{0x0114, 0x01},
	{0x0128, 0x00},
	{0x012a, 0x18},
	{0x012b, 0x00},
	{0x0164, 0x00},
	{0x0165, 0x00},
	{0x0166, 0x0c},
	{0x0167, 0xcf},
	{0x0168, 0x00},
	{0x0169, 0x00},
	{0x016a, 0x09},
	{0x016b, 0x9f},
	{0x016c, 0x0c},
	{0x016d, 0xd0},
	{0x016e, 0x09},
	{0x016f, 0xa0},
	{0x0170, 0x01},
	{0x0171, 0x01},
	{0x0174, 0x00},
	{0x0175, 0x00},
	{0x0301, 0x05},
	{0x0303, 0x01},
	{0x0304, 0x03},
	{0x0305, 0x03},
	{0x0306, 0x00},
	{0x0307, 0x39},
	{0x030b, 0x01},
	{0x030c, 0x00},
	{0x030d, 0x72},
	{0x0624, 0x0c},
	{0x0625, 0xd0},
	{0x0626, 0x09},
	{0x0627, 0xa0},
	{0x455e, 0x00},
	{0x471e, 0x4b},
	{0x4767, 0x0f},
	{0x4750, 0x14},
	{0x4540, 0x00},
	{0x47b4, 0x14},
	{0x4713, 0x30},
	{0x478b, 0x10},
	{0x478f, 0x10},
	{0x4793, 0x10},
	{0x4797, 0x0e},
	{0x479b, 0x0e},
	{0x0162, 0x0d},
	{0x0163, 0x78},
};

static const unsigned mode_1920x1080_regs[][2] = {
	{0x0100, 0x00},
	{0x30eb, 0x05},
	{0x30eb, 0x0c},
	{0x300a, 0xff},
	{0x300b, 0xff},
	{0x30eb, 0x05},
	{0x30eb, 0x09},
	{0x0114, 0x01},
	{0x0128, 0x00},
	{0x012a, 0x18},
	{0x012b, 0x00},
	{0x0162, 0x0d},
	{0x0163, 0x78},
	{0x0164, 0x02},
	{0x0165, 0xa8},
	{0x0166, 0x0a},
	{0x0167, 0x27},
	{0x0168, 0x02},
	{0x0169, 0xb4},
	{0x016a, 0x06},
	{0x016b, 0xeb},
	{0x016c, 0x07},
	{0x016d, 0x80},
	{0x016e, 0x04},
	{0x016f, 0x38},
	{0x0170, 0x01},
	{0x0171, 0x01},
	{0x0174, 0x00},
	{0x0175, 0x00},
	{0x0301, 0x05},
	{0x0303, 0x01},
	{0x0304, 0x03},
	{0x0305, 0x03},
	{0x0306, 0x00},
	{0x0307, 0x39},
	{0x030b, 0x01},
	{0x030c, 0x00},
	{0x030d, 0x72},
	{0x0624, 0x07},
	{0x0625, 0x80},
	{0x0626, 0x04},
	{0x0627, 0x38},
	{0x455e, 0x00},
	{0x471e, 0x4b},
	{0x4767, 0x0f},
	{0x4750, 0x14},
	{0x4540, 0x00},
	{0x47b4, 0x14},
	{0x4713, 0x30},
	{0x478b, 0x10},
	{0x478f, 0x10},
	{0x4793, 0x10},
	{0x4797, 0x0e},
	{0x479b, 0x0e},
};

static const unsigned raw8_framefmt_regs[][2] = {
	{0x018c, 0x08},
	{0x018d, 0x08},
	{0x0309, 0x08},
};
static const unsigned raw10_framefmt_regs[][2] = {
	{0x018c, 0x0a},
	{0x018d, 0x0a},
	{0x0309, 0x0a},

//	{0x0128, 0x01},
//	{0x0118, 0x00}, //TCLK_POST
//	{0x0119, 0x6f},
//	{0x011a, 0x00}, //THS_PREPARE
//	{0x011b, 0x2f},
//	{0x011c, 0x00}, //THS_ZERO_MIN
//	{0x011d, 0x57},
//	{0x011e, 0x00}, //THS_TRAIL
//	{0x011f, 0x2f},
//	{0x0120, 0x00}, //TCLK_TRAIL_MIN
//	{0x0121, 0x2f},
//	{0x0122, 0x00}, //TCLK_PREPARE
//	{0x0123, 0x2f},
//	{0x0124, 0x00}, //TCLK_ZERO
//	{0x0125, 0xbf},
//	{0x0126, 0x01}, //TLPX
//	{0x0127, 0xff}
};

static XIic iic;
static volatile u8 TransmitComplete;
static volatile u8 ReceiveComplete;

static void SendHandler(XIic *InstancePtr)
{
	TransmitComplete = 0;
}

static void ReceiveHandler(XIic *InstancePtr)
{
	ReceiveComplete = 0;
}

static void StatusHandler(XIic *InstancePtr, int Event)
{

}

static int iic_init(void)
{
	int rc;

	XIic_Config *cfg_ptr = XIic_LookupConfig(XPAR_AXI_IIC_DEVICE_ID);
	if (!cfg_ptr) {
		xil_printf("[iic] XIic_LookupConfig() failed\r\n");
		return XST_FAILURE;
	}

	rc = XIic_CfgInitialize(&iic, cfg_ptr, cfg_ptr->BaseAddress);
	if (rc != XST_SUCCESS) {
		xil_printf("[iic] XIic_CfgInitialize() failed\r\n");
		return rc;
	}

	XIic_SetSendHandler(&iic, &iic, (XIic_Handler) SendHandler);
	XIic_SetRecvHandler(&iic, &iic, (XIic_Handler) ReceiveHandler);
	XIic_SetStatusHandler(&iic, &iic, (XIic_StatusHandler) StatusHandler);

	XIntc_Connect(&AxiIntc, XPAR_AXI_INTC_AXI_IIC_IIC2INTC_IRPT_INTR, (XInterruptHandler) XIic_InterruptHandler, &iic);
	XIntc_Enable(&AxiIntc, XPAR_AXI_INTC_AXI_IIC_IIC2INTC_IRPT_INTR);

	return XST_SUCCESS;
}

static int iic_set_slave_addr(u8 addr)
{
	int rc;
	rc = XIic_SetAddress(&iic, XII_ADDR_TO_SEND_TYPE, addr);
	if (rc != XST_SUCCESS) {
		xil_printf("XIic_SetAddress FAILURE\n");
		return rc;
	}
	return XST_SUCCESS;
}

static int iic_write_data(const u8 *WriteBuffer, int len)
{
	int Status;
	unsigned timecnt = 1000000;

	TransmitComplete = 1;
	iic.Stats.TxErrors = 0;

	Status = XIic_Start(&iic);
	if (Status != XST_SUCCESS) {
		printf("iic_write_data XIic_Start fail %d\n", Status);
		return XST_FAILURE;
	}

	Status = XIic_MasterSend(&iic, (u8*)WriteBuffer, len);
	if (Status != XST_SUCCESS) {
		printf("iic_write_data XIic_MasterSend fail %d\n", Status);
		return XST_FAILURE;
	}

	while (((TransmitComplete) || (XIic_IsIicBusy(&iic) == TRUE)) && --timecnt) {
		usleep(1);
		//xil_printf(".");
	}
	if (TransmitComplete) {
		printf("iic_write_data timeout!!!\n");
	}

	Status = XIic_Stop(&iic);
	if (Status != XST_SUCCESS) {
		printf("iic_write_data XIic_Stop fail %d\n", Status);
		return XST_FAILURE;
	}

	return XST_SUCCESS;
}

static int iic_read_data(u8 *BufferPtr, int len)
{
	int Status;
	unsigned timecnt = 1000000;

	ReceiveComplete = 1;

	Status = XIic_Start(&iic);
	if (Status != XST_SUCCESS) {
		printf("iic_read_data XIic_Start fail %d\n", Status);
		return XST_FAILURE;
	}

	Status = XIic_MasterRecv(&iic, BufferPtr, len);
	if (Status != XST_SUCCESS) {
		printf("iic_read_data XIic_MasterRecv fail %d\n", Status);
		return XST_FAILURE;
	}

	while (((ReceiveComplete) || (XIic_IsIicBusy(&iic) == TRUE)) && --timecnt) {
		usleep(1);
		//xil_printf(".");
	}
	if (ReceiveComplete) {
		printf("iic_read_data timeout!!!\n");
	}

	Status = XIic_Stop(&iic);
	if (Status != XST_SUCCESS) {
		printf("iic_read_data XIic_Stop fail %d\n", Status);
		return XST_FAILURE;
	}

	return XST_SUCCESS;
}

static int imx219_iic_init()
{
	iic_init();

	//TCA9546 switch channel to RPI(channel 2)
	u8 data[] = {0x04};
	iic_set_slave_addr(0x74);
	int ret = iic_write_data(data, sizeof(data));
	if (ret != XST_SUCCESS) {
		printf("set TCA9546 channel to IAS1 fail\n");
		return -1;
	}

	iic_set_slave_addr(IMX219_SENSOR_ADDR);
	printf("imx219 iic initialized ok\n");

	return 0;
}

static void write_cmos_sensor(u16 addr, u8 data)
{
  	u8 TxBuffer[3] = {addr >> 8, addr & 0x0FF, data};
	iic_write_data(TxBuffer, sizeof(TxBuffer));
}

static u16 read_cmos_sensor(u16 addr)
{
  	u8 TxBuffer[2] = {addr >> 8, addr & 0x00FF};
  	u8 RxBuffer[1] = {0};
	int Status = iic_write_data(TxBuffer, sizeof(TxBuffer));
	if (Status == XST_SUCCESS) {
		Status = iic_read_data(RxBuffer, sizeof(RxBuffer));
	}
	if (Status != XST_SUCCESS) {
		return 0;
	}
	return (RxBuffer[0]);
}

static void write_cmos_sensor_2byte(u16 addr , u16 data)
{
  	u8 TxBuffer[4] = {addr >> 8, addr & 0x0FF, data >> 8, data & 0x0ff};
	iic_write_data(TxBuffer, sizeof(TxBuffer));
}

static u16 read_cmos_sensor_2(u16 addr)
{
  	u8 TxBuffer[2] = {addr >> 8, addr & 0x00FF};
  	u8 RxBuffer[2] = {0};
	int Status = iic_write_data(TxBuffer, sizeof(TxBuffer));
	if (Status == XST_SUCCESS) {
		Status = iic_read_data(RxBuffer, sizeof(RxBuffer));
	}
	if (Status != XST_SUCCESS) {
		return 0;
	}
	return (RxBuffer[0] << 8) | RxBuffer[1];
}

static u32 return_sensor_id(void)
{
    return read_cmos_sensor_2(0x0000);
}

int imx219_set_exposure(unsigned exposure)
{
	write_cmos_sensor_2byte(0x015a, exposure);
	return 0;
}

int imx219_set_gain(unsigned gain)
{
	if (gain < 256) {
		gain = 256;
	} else if (gain > 256 * 10) {
		gain = 256 * 10;
	}
	write_cmos_sensor(0x0157, 256 - 256 * 256 / gain);
	return 0;
}

int imx219_init(unsigned width, unsigned height, unsigned *p_max_exposure, unsigned *p_max_gain)
{
	int ret = 0;
	ret = imx219_iic_init();
	if (ret < 0) {
		return -1;
	}
	usleep(500000);

	u32 sns_id = return_sensor_id();
	printf("Sensor ID %04X (expect %04X)\n", sns_id, IMX219_SENSOR_ID);
	
	// write_cmos_sensor(IMX219_REG_MODE_SELECT, IMX219_MODE_STREAMING);
	write_cmos_sensor(IMX219_REG_MODE_SELECT, IMX219_MODE_STANDBY);
	if (width == 3280 && height == 2464) {
		for (unsigned i = 0; i < sizeof(mode_3280x2464_regs)/sizeof(mode_3280x2464_regs[0]); i++) {
			write_cmos_sensor(mode_3280x2464_regs[i][0], mode_3280x2464_regs[i][1]);
		}
	} else if (width == 1920 && height == 1080) {
		for (unsigned i = 0; i < sizeof(mode_1920x1080_regs)/sizeof(mode_1920x1080_regs[0]); i++) {
			write_cmos_sensor(mode_1920x1080_regs[i][0], mode_1920x1080_regs[i][1]);
		}
	} else {
		printf("not support resolution %u x %u\n", width, height);
	}
	for (unsigned i = 0; i < sizeof(raw10_framefmt_regs)/sizeof(raw10_framefmt_regs[0]); i++) {
		write_cmos_sensor(raw10_framefmt_regs[i][0], raw10_framefmt_regs[i][1]);
	}
	write_cmos_sensor(IMX219_REG_MODE_SELECT, IMX219_MODE_STREAMING);

	if (p_max_exposure) {
		*p_max_exposure = 2400;
	}
	if (p_max_gain) {
		*p_max_gain = 10u << 8;
	}

	printf("imx219_raw10_%ux%u_rpi initialize ok\n", width, height);
	return 0;
}
