################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CPP_SRCS += \
../Core/Src/Game/ComMessages/CombatMessage.cpp \
../Core/Src/Game/ComMessages/LabyrinthMessage.cpp \
../Core/Src/Game/ComMessages/PlayerChoiceMessage.cpp \
../Core/Src/Game/ComMessages/TextMessage.cpp 

OBJS += \
./Core/Src/Game/ComMessages/CombatMessage.o \
./Core/Src/Game/ComMessages/LabyrinthMessage.o \
./Core/Src/Game/ComMessages/PlayerChoiceMessage.o \
./Core/Src/Game/ComMessages/TextMessage.o 

CPP_DEPS += \
./Core/Src/Game/ComMessages/CombatMessage.d \
./Core/Src/Game/ComMessages/LabyrinthMessage.d \
./Core/Src/Game/ComMessages/PlayerChoiceMessage.d \
./Core/Src/Game/ComMessages/TextMessage.d 


# Each subdirectory must supply rules for building sources it contributes
Core/Src/Game/ComMessages/%.o Core/Src/Game/ComMessages/%.su Core/Src/Game/ComMessages/%.cyclo: ../Core/Src/Game/ComMessages/%.cpp Core/Src/Game/ComMessages/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m4 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F446xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -Wextra -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Core-2f-Src-2f-Game-2f-ComMessages

clean-Core-2f-Src-2f-Game-2f-ComMessages:
	-$(RM) ./Core/Src/Game/ComMessages/CombatMessage.cyclo ./Core/Src/Game/ComMessages/CombatMessage.d ./Core/Src/Game/ComMessages/CombatMessage.o ./Core/Src/Game/ComMessages/CombatMessage.su ./Core/Src/Game/ComMessages/LabyrinthMessage.cyclo ./Core/Src/Game/ComMessages/LabyrinthMessage.d ./Core/Src/Game/ComMessages/LabyrinthMessage.o ./Core/Src/Game/ComMessages/LabyrinthMessage.su ./Core/Src/Game/ComMessages/PlayerChoiceMessage.cyclo ./Core/Src/Game/ComMessages/PlayerChoiceMessage.d ./Core/Src/Game/ComMessages/PlayerChoiceMessage.o ./Core/Src/Game/ComMessages/PlayerChoiceMessage.su ./Core/Src/Game/ComMessages/TextMessage.cyclo ./Core/Src/Game/ComMessages/TextMessage.d ./Core/Src/Game/ComMessages/TextMessage.o ./Core/Src/Game/ComMessages/TextMessage.su

.PHONY: clean-Core-2f-Src-2f-Game-2f-ComMessages

