################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
LD_SRCS += \
../src/lscript.ld 

C_SRCS += \
../src/ar1335.c \
../src/camif.c \
../src/imx219.c \
../src/isp_pipe.c \
../src/main.c \
../src/ov5647.c \
../src/sys_intc.c \
../src/xdpdma_video_example.c \
../src/xdppsu_interrupt.c 

OBJS += \
./src/ar1335.o \
./src/camif.o \
./src/imx219.o \
./src/isp_pipe.o \
./src/main.o \
./src/ov5647.o \
./src/sys_intc.o \
./src/xdpdma_video_example.o \
./src/xdppsu_interrupt.o 

C_DEPS += \
./src/ar1335.d \
./src/camif.d \
./src/imx219.d \
./src/isp_pipe.d \
./src/main.d \
./src/ov5647.d \
./src/sys_intc.d \
./src/xdpdma_video_example.d \
./src/xdppsu_interrupt.d 


# Each subdirectory must supply rules for building sources it contributes
src/%.o: ../src/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: ARM v8 gcc compiler'
	aarch64-none-elf-gcc -Wall -O0 -g3 -c -fmessage-length=0 -MT"$@" -ID:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper/export/cisp_lite_kv260_wrapper/sw/cisp_lite_kv260_wrapper/standalone_psu_cortexa53_0/bspinclude/include -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


