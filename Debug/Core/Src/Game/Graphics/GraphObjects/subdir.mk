################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CPP_SRCS += \
../Core/Src/Game/Graphics/GraphObjects/Ghost.cpp \
../Core/Src/Game/Graphics/GraphObjects/Maze.cpp \
../Core/Src/Game/Graphics/GraphObjects/PacMan.cpp \
../Core/Src/Game/Graphics/GraphObjects/PowerBar.cpp 

OBJS += \
./Core/Src/Game/Graphics/GraphObjects/Ghost.o \
./Core/Src/Game/Graphics/GraphObjects/Maze.o \
./Core/Src/Game/Graphics/GraphObjects/PacMan.o \
./Core/Src/Game/Graphics/GraphObjects/PowerBar.o 

CPP_DEPS += \
./Core/Src/Game/Graphics/GraphObjects/Ghost.d \
./Core/Src/Game/Graphics/GraphObjects/Maze.d \
./Core/Src/Game/Graphics/GraphObjects/PacMan.d \
./Core/Src/Game/Graphics/GraphObjects/PowerBar.d 


# Each subdirectory must supply rules for building sources it contributes
Core/Src/Game/Graphics/GraphObjects/%.o Core/Src/Game/Graphics/GraphObjects/%.su Core/Src/Game/Graphics/GraphObjects/%.cyclo: ../Core/Src/Game/Graphics/GraphObjects/%.cpp Core/Src/Game/Graphics/GraphObjects/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m4 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -Wextra -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Core-2f-Src-2f-Game-2f-Graphics-2f-GraphObjects

clean-Core-2f-Src-2f-Game-2f-Graphics-2f-GraphObjects:
	-$(RM) ./Core/Src/Game/Graphics/GraphObjects/Ghost.cyclo ./Core/Src/Game/Graphics/GraphObjects/Ghost.d ./Core/Src/Game/Graphics/GraphObjects/Ghost.o ./Core/Src/Game/Graphics/GraphObjects/Ghost.su ./Core/Src/Game/Graphics/GraphObjects/Maze.cyclo ./Core/Src/Game/Graphics/GraphObjects/Maze.d ./Core/Src/Game/Graphics/GraphObjects/Maze.o ./Core/Src/Game/Graphics/GraphObjects/Maze.su ./Core/Src/Game/Graphics/GraphObjects/PacMan.cyclo ./Core/Src/Game/Graphics/GraphObjects/PacMan.d ./Core/Src/Game/Graphics/GraphObjects/PacMan.o ./Core/Src/Game/Graphics/GraphObjects/PacMan.su ./Core/Src/Game/Graphics/GraphObjects/PowerBar.cyclo ./Core/Src/Game/Graphics/GraphObjects/PowerBar.d ./Core/Src/Game/Graphics/GraphObjects/PowerBar.o ./Core/Src/Game/Graphics/GraphObjects/PowerBar.su

.PHONY: clean-Core-2f-Src-2f-Game-2f-Graphics-2f-GraphObjects

