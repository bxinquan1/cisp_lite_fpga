################################################################################
# Automatically-generated file. Do not edit!
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include src/subdir.mk
-include subdir.mk
-include objects.mk

ifneq ($(MAKECMDGOALS),clean)
ifneq ($(strip $(S_UPPER_DEPS)),)
-include $(S_UPPER_DEPS)
endif
ifneq ($(strip $(C_DEPS)),)
-include $(C_DEPS)
endif
endif

-include ../makefile.defs

# Add inputs and outputs from these tool invocations to the build variables 
ELFSIZE += \
cisp_lite_kv260.elf.size \


# All Target
all: cisp_lite_kv260.elf secondary-outputs

# Tool invocations
cisp_lite_kv260.elf: $(OBJS) ../src/lscript.ld $(USER_OBJS)
	@echo 'Building target: $@'
	@echo 'Invoking: ARM v8 gcc linker'
	aarch64-none-elf-gcc -Wl,-T -Wl,../src/lscript.ld -LD:/CISP_Lite_Root/cisp_lite_fpga/cisp_lite_kv260_vitis/cisp_lite_kv260_wrapper/export/cisp_lite_kv260_wrapper/sw/cisp_lite_kv260_wrapper/standalone_psu_cortexa53_0/bsplib/lib -o "cisp_lite_kv260.elf" $(OBJS) $(USER_OBJS) $(LIBS)
	@echo 'Finished building target: $@'
	@echo ' '

cisp_lite_kv260.elf.size: cisp_lite_kv260.elf
	@echo 'Invoking: ARM v8 Print Size'
	aarch64-none-elf-size cisp_lite_kv260.elf  |tee "cisp_lite_kv260.elf.size"
	@echo 'Finished building: $@'
	@echo ' '

# Other Targets
clean:
	-$(RM) $(EXECUTABLES)$(OBJS)$(S_UPPER_DEPS)$(C_DEPS)$(ELFSIZE) cisp_lite_kv260.elf
	-@echo ' '

secondary-outputs: $(ELFSIZE)

.PHONY: all clean dependents

-include ../makefile.targets
