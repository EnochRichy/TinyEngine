#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
ifeq "${IGNORE_LOCAL}" "TRUE"
# do not include local makefile. User is passing all local related variables already
else
include Makefile
# Include makefile containing local settings
ifeq "$(wildcard nbproject/Makefile-local-pic32cx_sg41_cult.mk)" "nbproject/Makefile-local-pic32cx_sg41_cult.mk"
include nbproject/Makefile-local-pic32cx_sg41_cult.mk
endif
endif

# Environment
MKDIR=gnumkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=pic32cx_sg41_cult
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
SOURCEFILES_QUOTED_IF_SPACED=../src/config/pic32cx_sg41_cult/peripheral/clock/plib_clock.c ../src/config/pic32cx_sg41_cult/peripheral/cmcc/plib_cmcc.c ../src/config/pic32cx_sg41_cult/peripheral/evsys/plib_evsys.c ../src/config/pic32cx_sg41_cult/peripheral/nvic/plib_nvic.c ../src/config/pic32cx_sg41_cult/peripheral/nvmctrl/plib_nvmctrl.c ../src/config/pic32cx_sg41_cult/peripheral/pm/plib_pm.c ../src/config/pic32cx_sg41_cult/peripheral/port/plib_port.c ../src/config/pic32cx_sg41_cult/peripheral/rstc/plib_rstc.c ../src/config/pic32cx_sg41_cult/peripheral/rtc/plib_rtc_timer.c ../src/config/pic32cx_sg41_cult/peripheral/sercom/usart/plib_sercom4_usart.c ../src/config/pic32cx_sg41_cult/peripheral/supc/plib_supc.c ../src/config/pic32cx_sg41_cult/peripheral/systick/plib_systick.c ../src/config/pic32cx_sg41_cult/stdio/xc32_monitor.c ../src/config/pic32cx_sg41_cult/libc_syscalls.c ../src/config/pic32cx_sg41_cult/initialization.c ../src/config/pic32cx_sg41_cult/startup_xc32.c ../src/config/pic32cx_sg41_cult/interrupts.c ../src/config/pic32cx_sg41_cult/exceptions.c ../src/main.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/802706826/plib_clock.o ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o ${OBJECTDIR}/_ext/800557340/plib_evsys.o ${OBJECTDIR}/_ext/1082822010/plib_nvic.o ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o ${OBJECTDIR}/_ext/2146375829/plib_pm.o ${OBJECTDIR}/_ext/1082875161/plib_port.o ${OBJECTDIR}/_ext/1082938632/plib_rstc.o ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o ${OBJECTDIR}/_ext/1082970221/plib_supc.o ${OBJECTDIR}/_ext/910576046/plib_systick.o ${OBJECTDIR}/_ext/601515182/xc32_monitor.o ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o ${OBJECTDIR}/_ext/2126026740/initialization.o ${OBJECTDIR}/_ext/2126026740/startup_xc32.o ${OBJECTDIR}/_ext/2126026740/interrupts.o ${OBJECTDIR}/_ext/2126026740/exceptions.o ${OBJECTDIR}/_ext/1360937237/main.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/802706826/plib_clock.o.d ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o.d ${OBJECTDIR}/_ext/800557340/plib_evsys.o.d ${OBJECTDIR}/_ext/1082822010/plib_nvic.o.d ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o.d ${OBJECTDIR}/_ext/2146375829/plib_pm.o.d ${OBJECTDIR}/_ext/1082875161/plib_port.o.d ${OBJECTDIR}/_ext/1082938632/plib_rstc.o.d ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o.d ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o.d ${OBJECTDIR}/_ext/1082970221/plib_supc.o.d ${OBJECTDIR}/_ext/910576046/plib_systick.o.d ${OBJECTDIR}/_ext/601515182/xc32_monitor.o.d ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o.d ${OBJECTDIR}/_ext/2126026740/initialization.o.d ${OBJECTDIR}/_ext/2126026740/startup_xc32.o.d ${OBJECTDIR}/_ext/2126026740/interrupts.o.d ${OBJECTDIR}/_ext/2126026740/exceptions.o.d ${OBJECTDIR}/_ext/1360937237/main.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/802706826/plib_clock.o ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o ${OBJECTDIR}/_ext/800557340/plib_evsys.o ${OBJECTDIR}/_ext/1082822010/plib_nvic.o ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o ${OBJECTDIR}/_ext/2146375829/plib_pm.o ${OBJECTDIR}/_ext/1082875161/plib_port.o ${OBJECTDIR}/_ext/1082938632/plib_rstc.o ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o ${OBJECTDIR}/_ext/1082970221/plib_supc.o ${OBJECTDIR}/_ext/910576046/plib_systick.o ${OBJECTDIR}/_ext/601515182/xc32_monitor.o ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o ${OBJECTDIR}/_ext/2126026740/initialization.o ${OBJECTDIR}/_ext/2126026740/startup_xc32.o ${OBJECTDIR}/_ext/2126026740/interrupts.o ${OBJECTDIR}/_ext/2126026740/exceptions.o ${OBJECTDIR}/_ext/1360937237/main.o

# Source Files
SOURCEFILES=../src/config/pic32cx_sg41_cult/peripheral/clock/plib_clock.c ../src/config/pic32cx_sg41_cult/peripheral/cmcc/plib_cmcc.c ../src/config/pic32cx_sg41_cult/peripheral/evsys/plib_evsys.c ../src/config/pic32cx_sg41_cult/peripheral/nvic/plib_nvic.c ../src/config/pic32cx_sg41_cult/peripheral/nvmctrl/plib_nvmctrl.c ../src/config/pic32cx_sg41_cult/peripheral/pm/plib_pm.c ../src/config/pic32cx_sg41_cult/peripheral/port/plib_port.c ../src/config/pic32cx_sg41_cult/peripheral/rstc/plib_rstc.c ../src/config/pic32cx_sg41_cult/peripheral/rtc/plib_rtc_timer.c ../src/config/pic32cx_sg41_cult/peripheral/sercom/usart/plib_sercom4_usart.c ../src/config/pic32cx_sg41_cult/peripheral/supc/plib_supc.c ../src/config/pic32cx_sg41_cult/peripheral/systick/plib_systick.c ../src/config/pic32cx_sg41_cult/stdio/xc32_monitor.c ../src/config/pic32cx_sg41_cult/libc_syscalls.c ../src/config/pic32cx_sg41_cult/initialization.c ../src/config/pic32cx_sg41_cult/startup_xc32.c ../src/config/pic32cx_sg41_cult/interrupts.c ../src/config/pic32cx_sg41_cult/exceptions.c ../src/main.c

# Pack Options 
PACK_COMMON_OPTIONS=-I "${CMSIS_DIR}/CMSIS/Core/Include"



CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
# fixDeps replaces a bunch of sed/cat/printf statements that slow down the build
FIXDEPS=fixDeps

.build-conf:  ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-pic32cx_sg41_cult.mk ${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=32CX1025SG41128
MP_LINKER_FILE_OPTION=,--script="..\src\config\pic32cx_sg41_cult\PIC32CX1025SG41128.ld"
# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assembleWithPreprocess
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/_ext/802706826/plib_clock.o: ../src/config/pic32cx_sg41_cult/peripheral/clock/plib_clock.c  .generated_files/flags/pic32cx_sg41_cult/17f29fcd0d38a4fda5d7e7fedd49ce6f2636438d .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/802706826" 
	@${RM} ${OBJECTDIR}/_ext/802706826/plib_clock.o.d 
	@${RM} ${OBJECTDIR}/_ext/802706826/plib_clock.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/802706826/plib_clock.o.d" -o ${OBJECTDIR}/_ext/802706826/plib_clock.o ../src/config/pic32cx_sg41_cult/peripheral/clock/plib_clock.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082485474/plib_cmcc.o: ../src/config/pic32cx_sg41_cult/peripheral/cmcc/plib_cmcc.c  .generated_files/flags/pic32cx_sg41_cult/948fe0186d4b738c0512024c5e7c33cfdeee5baf .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082485474" 
	@${RM} ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082485474/plib_cmcc.o.d" -o ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o ../src/config/pic32cx_sg41_cult/peripheral/cmcc/plib_cmcc.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/800557340/plib_evsys.o: ../src/config/pic32cx_sg41_cult/peripheral/evsys/plib_evsys.c  .generated_files/flags/pic32cx_sg41_cult/d59961e1e7a96e604f3494ade7e7f4eb67b5501c .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/800557340" 
	@${RM} ${OBJECTDIR}/_ext/800557340/plib_evsys.o.d 
	@${RM} ${OBJECTDIR}/_ext/800557340/plib_evsys.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/800557340/plib_evsys.o.d" -o ${OBJECTDIR}/_ext/800557340/plib_evsys.o ../src/config/pic32cx_sg41_cult/peripheral/evsys/plib_evsys.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082822010/plib_nvic.o: ../src/config/pic32cx_sg41_cult/peripheral/nvic/plib_nvic.c  .generated_files/flags/pic32cx_sg41_cult/7330a52e20bca77ddd3eecdfa5ec1fb796a3f2f1 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082822010" 
	@${RM} ${OBJECTDIR}/_ext/1082822010/plib_nvic.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082822010/plib_nvic.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082822010/plib_nvic.o.d" -o ${OBJECTDIR}/_ext/1082822010/plib_nvic.o ../src/config/pic32cx_sg41_cult/peripheral/nvic/plib_nvic.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o: ../src/config/pic32cx_sg41_cult/peripheral/nvmctrl/plib_nvmctrl.c  .generated_files/flags/pic32cx_sg41_cult/3dc0545e7ac26362340c3b4a703f3f00a29bcaf .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1145051144" 
	@${RM} ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o.d 
	@${RM} ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o.d" -o ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o ../src/config/pic32cx_sg41_cult/peripheral/nvmctrl/plib_nvmctrl.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2146375829/plib_pm.o: ../src/config/pic32cx_sg41_cult/peripheral/pm/plib_pm.c  .generated_files/flags/pic32cx_sg41_cult/712db8e50d8b247d8ec37e7dc317d099f3d26a63 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2146375829" 
	@${RM} ${OBJECTDIR}/_ext/2146375829/plib_pm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2146375829/plib_pm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2146375829/plib_pm.o.d" -o ${OBJECTDIR}/_ext/2146375829/plib_pm.o ../src/config/pic32cx_sg41_cult/peripheral/pm/plib_pm.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082875161/plib_port.o: ../src/config/pic32cx_sg41_cult/peripheral/port/plib_port.c  .generated_files/flags/pic32cx_sg41_cult/ca856f7ff39bd1ea0a7fcae9921fded7c8922b51 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082875161" 
	@${RM} ${OBJECTDIR}/_ext/1082875161/plib_port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082875161/plib_port.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082875161/plib_port.o.d" -o ${OBJECTDIR}/_ext/1082875161/plib_port.o ../src/config/pic32cx_sg41_cult/peripheral/port/plib_port.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082938632/plib_rstc.o: ../src/config/pic32cx_sg41_cult/peripheral/rstc/plib_rstc.c  .generated_files/flags/pic32cx_sg41_cult/5b728ec1c1b17b8caa8942918f2d647cb4b21a70 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082938632" 
	@${RM} ${OBJECTDIR}/_ext/1082938632/plib_rstc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082938632/plib_rstc.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082938632/plib_rstc.o.d" -o ${OBJECTDIR}/_ext/1082938632/plib_rstc.o ../src/config/pic32cx_sg41_cult/peripheral/rstc/plib_rstc.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o: ../src/config/pic32cx_sg41_cult/peripheral/rtc/plib_rtc_timer.c  .generated_files/flags/pic32cx_sg41_cult/67488991006884a1fe771e81542afa648643fcef .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2113143497" 
	@${RM} ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o.d 
	@${RM} ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o.d" -o ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o ../src/config/pic32cx_sg41_cult/peripheral/rtc/plib_rtc_timer.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o: ../src/config/pic32cx_sg41_cult/peripheral/sercom/usart/plib_sercom4_usart.c  .generated_files/flags/pic32cx_sg41_cult/9a64ab41eaed5345da716ab192a4ac9e82684c05 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/833338671" 
	@${RM} ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o.d 
	@${RM} ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o.d" -o ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o ../src/config/pic32cx_sg41_cult/peripheral/sercom/usart/plib_sercom4_usart.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082970221/plib_supc.o: ../src/config/pic32cx_sg41_cult/peripheral/supc/plib_supc.c  .generated_files/flags/pic32cx_sg41_cult/ec666a9bd0b3a4e99e771624147c8225dd0057ed .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082970221" 
	@${RM} ${OBJECTDIR}/_ext/1082970221/plib_supc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082970221/plib_supc.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082970221/plib_supc.o.d" -o ${OBJECTDIR}/_ext/1082970221/plib_supc.o ../src/config/pic32cx_sg41_cult/peripheral/supc/plib_supc.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/910576046/plib_systick.o: ../src/config/pic32cx_sg41_cult/peripheral/systick/plib_systick.c  .generated_files/flags/pic32cx_sg41_cult/63bc424b5558d9e5e28ebf6342fcda84b6045b71 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/910576046" 
	@${RM} ${OBJECTDIR}/_ext/910576046/plib_systick.o.d 
	@${RM} ${OBJECTDIR}/_ext/910576046/plib_systick.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/910576046/plib_systick.o.d" -o ${OBJECTDIR}/_ext/910576046/plib_systick.o ../src/config/pic32cx_sg41_cult/peripheral/systick/plib_systick.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/601515182/xc32_monitor.o: ../src/config/pic32cx_sg41_cult/stdio/xc32_monitor.c  .generated_files/flags/pic32cx_sg41_cult/6357e51aacdc15229744b4039796e0a3538a9cb4 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/601515182" 
	@${RM} ${OBJECTDIR}/_ext/601515182/xc32_monitor.o.d 
	@${RM} ${OBJECTDIR}/_ext/601515182/xc32_monitor.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/601515182/xc32_monitor.o.d" -o ${OBJECTDIR}/_ext/601515182/xc32_monitor.o ../src/config/pic32cx_sg41_cult/stdio/xc32_monitor.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/libc_syscalls.o: ../src/config/pic32cx_sg41_cult/libc_syscalls.c  .generated_files/flags/pic32cx_sg41_cult/e0ad3ea467956d7515fda3b79b3cd9f55fab9ca5 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/libc_syscalls.o.d" -o ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o ../src/config/pic32cx_sg41_cult/libc_syscalls.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/initialization.o: ../src/config/pic32cx_sg41_cult/initialization.c  .generated_files/flags/pic32cx_sg41_cult/8f9bbb6cf6cae74c3336c15df9b1200eaebf7a19 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/initialization.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/initialization.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/initialization.o.d" -o ${OBJECTDIR}/_ext/2126026740/initialization.o ../src/config/pic32cx_sg41_cult/initialization.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/startup_xc32.o: ../src/config/pic32cx_sg41_cult/startup_xc32.c  .generated_files/flags/pic32cx_sg41_cult/b4032deaff1530af893ee9228ec311915ac3147b .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/startup_xc32.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/startup_xc32.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/startup_xc32.o.d" -o ${OBJECTDIR}/_ext/2126026740/startup_xc32.o ../src/config/pic32cx_sg41_cult/startup_xc32.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/interrupts.o: ../src/config/pic32cx_sg41_cult/interrupts.c  .generated_files/flags/pic32cx_sg41_cult/9e79e7d1c3d828e1e63497bdd73f436a056fb756 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/interrupts.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/interrupts.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/interrupts.o.d" -o ${OBJECTDIR}/_ext/2126026740/interrupts.o ../src/config/pic32cx_sg41_cult/interrupts.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/exceptions.o: ../src/config/pic32cx_sg41_cult/exceptions.c  .generated_files/flags/pic32cx_sg41_cult/6bf0d9386f986c7d18e9965ee53fd31ca82eb9a5 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/exceptions.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/exceptions.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/exceptions.o.d" -o ${OBJECTDIR}/_ext/2126026740/exceptions.o ../src/config/pic32cx_sg41_cult/exceptions.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/main.o: ../src/main.c  .generated_files/flags/pic32cx_sg41_cult/9b36d47c435b95825018fd458c0f20f0b685834a .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG -D__MPLAB_DEBUGGER_PKOB4=1  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/main.o.d" -o ${OBJECTDIR}/_ext/1360937237/main.o ../src/main.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
else
${OBJECTDIR}/_ext/802706826/plib_clock.o: ../src/config/pic32cx_sg41_cult/peripheral/clock/plib_clock.c  .generated_files/flags/pic32cx_sg41_cult/277a4377c096a6e4154b02ce966a958e8c62275d .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/802706826" 
	@${RM} ${OBJECTDIR}/_ext/802706826/plib_clock.o.d 
	@${RM} ${OBJECTDIR}/_ext/802706826/plib_clock.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/802706826/plib_clock.o.d" -o ${OBJECTDIR}/_ext/802706826/plib_clock.o ../src/config/pic32cx_sg41_cult/peripheral/clock/plib_clock.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082485474/plib_cmcc.o: ../src/config/pic32cx_sg41_cult/peripheral/cmcc/plib_cmcc.c  .generated_files/flags/pic32cx_sg41_cult/3e8d2ad62b7eaccc0e3a215f619ec0d7f3cfb3be .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082485474" 
	@${RM} ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082485474/plib_cmcc.o.d" -o ${OBJECTDIR}/_ext/1082485474/plib_cmcc.o ../src/config/pic32cx_sg41_cult/peripheral/cmcc/plib_cmcc.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/800557340/plib_evsys.o: ../src/config/pic32cx_sg41_cult/peripheral/evsys/plib_evsys.c  .generated_files/flags/pic32cx_sg41_cult/1c1a635195552d98f85fd6110a2025b0ec974781 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/800557340" 
	@${RM} ${OBJECTDIR}/_ext/800557340/plib_evsys.o.d 
	@${RM} ${OBJECTDIR}/_ext/800557340/plib_evsys.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/800557340/plib_evsys.o.d" -o ${OBJECTDIR}/_ext/800557340/plib_evsys.o ../src/config/pic32cx_sg41_cult/peripheral/evsys/plib_evsys.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082822010/plib_nvic.o: ../src/config/pic32cx_sg41_cult/peripheral/nvic/plib_nvic.c  .generated_files/flags/pic32cx_sg41_cult/6be26718ef26b6cd6c8374a13e8b0441baa74f1f .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082822010" 
	@${RM} ${OBJECTDIR}/_ext/1082822010/plib_nvic.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082822010/plib_nvic.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082822010/plib_nvic.o.d" -o ${OBJECTDIR}/_ext/1082822010/plib_nvic.o ../src/config/pic32cx_sg41_cult/peripheral/nvic/plib_nvic.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o: ../src/config/pic32cx_sg41_cult/peripheral/nvmctrl/plib_nvmctrl.c  .generated_files/flags/pic32cx_sg41_cult/a719cc2c215a92ed62f9c51594774204446d7f01 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1145051144" 
	@${RM} ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o.d 
	@${RM} ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o.d" -o ${OBJECTDIR}/_ext/1145051144/plib_nvmctrl.o ../src/config/pic32cx_sg41_cult/peripheral/nvmctrl/plib_nvmctrl.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2146375829/plib_pm.o: ../src/config/pic32cx_sg41_cult/peripheral/pm/plib_pm.c  .generated_files/flags/pic32cx_sg41_cult/f09608ef8fbcf04c7ee34202c48421b5ead60b10 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2146375829" 
	@${RM} ${OBJECTDIR}/_ext/2146375829/plib_pm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2146375829/plib_pm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2146375829/plib_pm.o.d" -o ${OBJECTDIR}/_ext/2146375829/plib_pm.o ../src/config/pic32cx_sg41_cult/peripheral/pm/plib_pm.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082875161/plib_port.o: ../src/config/pic32cx_sg41_cult/peripheral/port/plib_port.c  .generated_files/flags/pic32cx_sg41_cult/1eb62ca57c503c6265dabe4997ca77d531fcea4 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082875161" 
	@${RM} ${OBJECTDIR}/_ext/1082875161/plib_port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082875161/plib_port.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082875161/plib_port.o.d" -o ${OBJECTDIR}/_ext/1082875161/plib_port.o ../src/config/pic32cx_sg41_cult/peripheral/port/plib_port.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082938632/plib_rstc.o: ../src/config/pic32cx_sg41_cult/peripheral/rstc/plib_rstc.c  .generated_files/flags/pic32cx_sg41_cult/15250c3d404cf88cfc17584ee8ab91967e6b5f9b .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082938632" 
	@${RM} ${OBJECTDIR}/_ext/1082938632/plib_rstc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082938632/plib_rstc.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082938632/plib_rstc.o.d" -o ${OBJECTDIR}/_ext/1082938632/plib_rstc.o ../src/config/pic32cx_sg41_cult/peripheral/rstc/plib_rstc.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o: ../src/config/pic32cx_sg41_cult/peripheral/rtc/plib_rtc_timer.c  .generated_files/flags/pic32cx_sg41_cult/a7b09951f7691675e0cf2a0aa3de139aa657106f .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2113143497" 
	@${RM} ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o.d 
	@${RM} ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o.d" -o ${OBJECTDIR}/_ext/2113143497/plib_rtc_timer.o ../src/config/pic32cx_sg41_cult/peripheral/rtc/plib_rtc_timer.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o: ../src/config/pic32cx_sg41_cult/peripheral/sercom/usart/plib_sercom4_usart.c  .generated_files/flags/pic32cx_sg41_cult/70fcf927afba561281ae5a00cff30de07f2e4518 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/833338671" 
	@${RM} ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o.d 
	@${RM} ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o.d" -o ${OBJECTDIR}/_ext/833338671/plib_sercom4_usart.o ../src/config/pic32cx_sg41_cult/peripheral/sercom/usart/plib_sercom4_usart.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1082970221/plib_supc.o: ../src/config/pic32cx_sg41_cult/peripheral/supc/plib_supc.c  .generated_files/flags/pic32cx_sg41_cult/b85f025ad8a07c54b42e0d7482f37abd9481f7ca .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1082970221" 
	@${RM} ${OBJECTDIR}/_ext/1082970221/plib_supc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1082970221/plib_supc.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1082970221/plib_supc.o.d" -o ${OBJECTDIR}/_ext/1082970221/plib_supc.o ../src/config/pic32cx_sg41_cult/peripheral/supc/plib_supc.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/910576046/plib_systick.o: ../src/config/pic32cx_sg41_cult/peripheral/systick/plib_systick.c  .generated_files/flags/pic32cx_sg41_cult/e220caeafff10f81e7c676629f71eba433ec3834 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/910576046" 
	@${RM} ${OBJECTDIR}/_ext/910576046/plib_systick.o.d 
	@${RM} ${OBJECTDIR}/_ext/910576046/plib_systick.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/910576046/plib_systick.o.d" -o ${OBJECTDIR}/_ext/910576046/plib_systick.o ../src/config/pic32cx_sg41_cult/peripheral/systick/plib_systick.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/601515182/xc32_monitor.o: ../src/config/pic32cx_sg41_cult/stdio/xc32_monitor.c  .generated_files/flags/pic32cx_sg41_cult/58e72ec474def61d4ac5613a59368fbf95bb6827 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/601515182" 
	@${RM} ${OBJECTDIR}/_ext/601515182/xc32_monitor.o.d 
	@${RM} ${OBJECTDIR}/_ext/601515182/xc32_monitor.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/601515182/xc32_monitor.o.d" -o ${OBJECTDIR}/_ext/601515182/xc32_monitor.o ../src/config/pic32cx_sg41_cult/stdio/xc32_monitor.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/libc_syscalls.o: ../src/config/pic32cx_sg41_cult/libc_syscalls.c  .generated_files/flags/pic32cx_sg41_cult/a1ac97e43ec3f8864543c93d7a3fd905e896899b .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/libc_syscalls.o.d" -o ${OBJECTDIR}/_ext/2126026740/libc_syscalls.o ../src/config/pic32cx_sg41_cult/libc_syscalls.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/initialization.o: ../src/config/pic32cx_sg41_cult/initialization.c  .generated_files/flags/pic32cx_sg41_cult/56480ce38347833404b904d22523e30448be3934 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/initialization.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/initialization.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/initialization.o.d" -o ${OBJECTDIR}/_ext/2126026740/initialization.o ../src/config/pic32cx_sg41_cult/initialization.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/startup_xc32.o: ../src/config/pic32cx_sg41_cult/startup_xc32.c  .generated_files/flags/pic32cx_sg41_cult/6e24d0868d3dc1006e548684e5ad72e9593a7160 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/startup_xc32.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/startup_xc32.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/startup_xc32.o.d" -o ${OBJECTDIR}/_ext/2126026740/startup_xc32.o ../src/config/pic32cx_sg41_cult/startup_xc32.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/interrupts.o: ../src/config/pic32cx_sg41_cult/interrupts.c  .generated_files/flags/pic32cx_sg41_cult/5cb0ba0bfe7d731917a9665413108b512b51af69 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/interrupts.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/interrupts.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/interrupts.o.d" -o ${OBJECTDIR}/_ext/2126026740/interrupts.o ../src/config/pic32cx_sg41_cult/interrupts.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2126026740/exceptions.o: ../src/config/pic32cx_sg41_cult/exceptions.c  .generated_files/flags/pic32cx_sg41_cult/f64c2082055697f451bc1753bd80daeeb5d71860 .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2126026740" 
	@${RM} ${OBJECTDIR}/_ext/2126026740/exceptions.o.d 
	@${RM} ${OBJECTDIR}/_ext/2126026740/exceptions.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/2126026740/exceptions.o.d" -o ${OBJECTDIR}/_ext/2126026740/exceptions.o ../src/config/pic32cx_sg41_cult/exceptions.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/main.o: ../src/main.c  .generated_files/flags/pic32cx_sg41_cult/d5a4bfb37a703e4a6694bd9c53a078158ea9abab .generated_files/flags/pic32cx_sg41_cult/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/pic32cx_sg41_cult" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/packs/PIC32CX1025SG41128_DFP" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/main.o.d" -o ${OBJECTDIR}/_ext/1360937237/main.o ../src/main.c    -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compileCPP
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    ../src/config/pic32cx_sg41_cult/PIC32CX1025SG41128.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -g  -D__MPLAB_DEBUGGER_PKOB4=1 -mprocessor=$(MP_PROCESSOR_OPTION)  -mno-device-startup-code -o ${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D=__DEBUG_D,--defsym=__MPLAB_DEBUGGER_PKOB4=1,--defsym=_min_heap_size=512,--gc-sections,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	
else
${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   ../src/config/pic32cx_sg41_cult/PIC32CX1025SG41128.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -mprocessor=$(MP_PROCESSOR_OPTION)  -mno-device-startup-code -o ${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_pic32cx_sg41_cult=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=_min_heap_size=512,--gc-sections,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	${MP_CC_DIR}\\xc32-bin2hex ${DISTDIR}/pic32cx_sg41_cult.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} 
endif


# Subprojects
.build-subprojects:


# Subprojects
.clean-subprojects:

# Clean Targets
.clean-conf: ${CLEAN_SUBPROJECTS}
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Enable dependency checking
.dep.inc: .depcheck-impl

DEPFILES=$(wildcard ${POSSIBLE_DEPFILES})
ifneq (${DEPFILES},)
include ${DEPFILES}
endif
