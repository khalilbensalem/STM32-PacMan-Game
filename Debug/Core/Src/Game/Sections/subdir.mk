################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CPP_SRCS += \
../Core/Src/Game/Sections/Combat.cpp \
../Core/Src/Game/Sections/LabyrinthGame.cpp \
../Core/Src/Game/Sections/Menu.cpp \
../Core/Src/Game/Sections/VictoryScreen.cpp 

OBJS += \
./Core/Src/Game/Sections/Combat.o \
./Core/Src/Game/Sections/LabyrinthGame.o \
./Core/Src/Game/Sections/Menu.o \
./Core/Src/Game/Sections/VictoryScreen.o 

CPP_DEPS += \
./Core/Src/Game/Sections/Combat.d \
./Core/Src/Game/Sections/LabyrinthGame.d \
./Core/Src/Game/Sections/Menu.d \
./Core/Src/Game/Sections/VictoryScreen.d 


# Each subdirectory must supply rules for building sources it contributes
Core/Src/Game/Sections/%.o Core/Src/Game/Sections/%.su Core/Src/Game/Sections/%.cyclo: ../Core/Src/Game/Sections/%.cpp Core/Src/Game/Sections/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m4 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -Wextra -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Core-2f-Src-2f-Game-2f-Sections

clean-Core-2f-Src-2f-Game-2f-Sections:
	-$(RM) ./Core/Src/Game/Sections/Combat.cyclo ./Core/Src/Game/Sections/Combat.d ./Core/Src/Game/Sections/Combat.o ./Core/Src/Game/Sections/Combat.su ./Core/Src/Game/Sections/LabyrinthGame.cyclo ./Core/Src/Game/Sections/LabyrinthGame.d ./Core/Src/Game/Sections/LabyrinthGame.o ./Core/Src/Game/Sections/LabyrinthGame.su ./Core/Src/Game/Sections/Menu.cyclo ./Core/Src/Game/Sections/Menu.d ./Core/Src/Game/Sections/Menu.o ./Core/Src/Game/Sections/Menu.su ./Core/Src/Game/Sections/VictoryScreen.cyclo ./Core/Src/Game/Sections/VictoryScreen.d ./Core/Src/Game/Sections/VictoryScreen.o ./Core/Src/Game/Sections/VictoryScreen.su

.PHONY: clean-Core-2f-Src-2f-Game-2f-Sections

