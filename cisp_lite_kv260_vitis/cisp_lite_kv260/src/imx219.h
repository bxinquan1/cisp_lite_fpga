
#ifndef __IMX219_H__
#define __IMX219_H__

int imx219_init(unsigned width, unsigned height, unsigned *p_max_exposure, unsigned *p_max_gain);
int imx219_set_exposure(unsigned exposure);
int imx219_set_gain(unsigned gain);


#endif
