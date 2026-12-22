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
ifeq "$(wildcard nbproject/Makefile-local-default.mk)" "nbproject/Makefile-local-default.mk"
include nbproject/Makefile-local-default.mk
endif
endif

# Environment
MKDIR=gnumkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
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
SOURCEFILES_QUOTED_IF_SPACED=../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1.c ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1_device.c ../src/config/default/peripheral/clock/plib_clock.c ../src/config/default/peripheral/cmcc/plib_cmcc.c ../src/config/default/peripheral/dmac/plib_dmac.c ../src/config/default/peripheral/eic/plib_eic.c ../src/config/default/peripheral/evsys/plib_evsys.c ../src/config/default/peripheral/nvic/plib_nvic.c ../src/config/default/peripheral/nvmctrl/plib_nvmctrl.c ../src/config/default/peripheral/port/plib_port.c ../src/config/default/peripheral/sercom/i2c_master/plib_sercom3_i2c_master.c ../src/config/default/peripheral/sercom/usart/plib_sercom2_usart.c ../src/config/default/peripheral/tc/plib_tc0.c ../src/config/default/stdio/xc32_monitor.c ../src/config/default/system/cache/sys_cache.c ../src/config/default/system/int/src/sys_int.c ../src/config/default/usb/src/usb_device.c ../src/config/default/usb/src/usb_device_cdc.c ../src/config/default/usb/src/usb_device_cdc_acm.c ../src/config/default/usb/src/usb_device_endpoint_functions.c ../src/config/default/initialization.c ../src/config/default/interrupts.c ../src/config/default/exceptions.c ../src/config/default/startup_xc32.c ../src/config/default/libc_syscalls.c ../src/config/default/tasks.c ../src/config/default/usb_device_init_data.c ../src/power_mgmt.c ../src/img_preprocess.c ../src/TinyEngine/codegen/Source/genModel.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.c ../src/TinyEngine/src/kernels/fp_requantize_op/add_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch8_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch16_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch24_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch48_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask_partialCH.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/mat_mul_kernels_fpreq.c ../src/TinyEngine/src/kernels/int_forward_op/add.c ../src/TinyEngine/src/kernels/int_forward_op/arm_convolve_s8_4col.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel3_input3_s8_s16.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.c ../src/TinyEngine/src/kernels/int_forward_op/avgpooling.c ../src/TinyEngine/src/kernels/int_forward_op/concat_ch.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_SRAM.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch8.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch16.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch24.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch48.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_kbuf.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_oddch.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_skip_pad.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel2x3_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_stride1_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3x2_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride1_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/element_mult.c ../src/TinyEngine/src/kernels/int_forward_op/fully_connected.c ../src/TinyEngine/src/kernels/int_forward_op/mat_mul_fp.c ../src/TinyEngine/src/kernels/int_forward_op/mat_mult_kernels.c ../src/TinyEngine/src/kernels/int_forward_op/maxpooling.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_convolve_s8_kernel3_inputch3_stride2.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.c ../src/TinyEngine/src/kernels/int_forward_op/stable_softmax.c ../src/TinyEngine/src/kernels/int_forward_op/upsample_byte.c ../src/app_ml.cpp ../src/main.c ../src/camera_capture.c ../src/camera_hal_same54.c ../src/ov7670.c ../src/app.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o ${OBJECTDIR}/_ext/1984496892/plib_clock.o ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o ${OBJECTDIR}/_ext/1865161661/plib_dmac.o ${OBJECTDIR}/_ext/60167341/plib_eic.o ${OBJECTDIR}/_ext/1986646378/plib_evsys.o ${OBJECTDIR}/_ext/1865468468/plib_nvic.o ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o ${OBJECTDIR}/_ext/1865521619/plib_port.o ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o ${OBJECTDIR}/_ext/829342655/plib_tc0.o ${OBJECTDIR}/_ext/163028504/xc32_monitor.o ${OBJECTDIR}/_ext/1014039709/sys_cache.o ${OBJECTDIR}/_ext/1881668453/sys_int.o ${OBJECTDIR}/_ext/308758920/usb_device.o ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o ${OBJECTDIR}/_ext/1171490990/initialization.o ${OBJECTDIR}/_ext/1171490990/interrupts.o ${OBJECTDIR}/_ext/1171490990/exceptions.o ${OBJECTDIR}/_ext/1171490990/startup_xc32.o ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o ${OBJECTDIR}/_ext/1171490990/tasks.o ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o ${OBJECTDIR}/_ext/1360937237/power_mgmt.o ${OBJECTDIR}/_ext/1360937237/img_preprocess.o ${OBJECTDIR}/_ext/2044522182/genModel.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/564489790/add_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o ${OBJECTDIR}/_ext/1408189694/add.o ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o ${OBJECTDIR}/_ext/1408189694/avgpooling.o ${OBJECTDIR}/_ext/1408189694/concat_ch.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/element_mult.o ${OBJECTDIR}/_ext/1408189694/fully_connected.o ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o ${OBJECTDIR}/_ext/1408189694/maxpooling.o ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o ${OBJECTDIR}/_ext/1408189694/stable_softmax.o ${OBJECTDIR}/_ext/1408189694/upsample_byte.o ${OBJECTDIR}/_ext/1360937237/app_ml.o ${OBJECTDIR}/_ext/1360937237/main.o ${OBJECTDIR}/_ext/1360937237/camera_capture.o ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o ${OBJECTDIR}/_ext/1360937237/ov7670.o ${OBJECTDIR}/_ext/1360937237/app.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o.d ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o.d ${OBJECTDIR}/_ext/1984496892/plib_clock.o.d ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o.d ${OBJECTDIR}/_ext/1865161661/plib_dmac.o.d ${OBJECTDIR}/_ext/60167341/plib_eic.o.d ${OBJECTDIR}/_ext/1986646378/plib_evsys.o.d ${OBJECTDIR}/_ext/1865468468/plib_nvic.o.d ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o.d ${OBJECTDIR}/_ext/1865521619/plib_port.o.d ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o.d ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o.d ${OBJECTDIR}/_ext/829342655/plib_tc0.o.d ${OBJECTDIR}/_ext/163028504/xc32_monitor.o.d ${OBJECTDIR}/_ext/1014039709/sys_cache.o.d ${OBJECTDIR}/_ext/1881668453/sys_int.o.d ${OBJECTDIR}/_ext/308758920/usb_device.o.d ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o.d ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o.d ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o.d ${OBJECTDIR}/_ext/1171490990/initialization.o.d ${OBJECTDIR}/_ext/1171490990/interrupts.o.d ${OBJECTDIR}/_ext/1171490990/exceptions.o.d ${OBJECTDIR}/_ext/1171490990/startup_xc32.o.d ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o.d ${OBJECTDIR}/_ext/1171490990/tasks.o.d ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o.d ${OBJECTDIR}/_ext/1360937237/power_mgmt.o.d ${OBJECTDIR}/_ext/1360937237/img_preprocess.o.d ${OBJECTDIR}/_ext/2044522182/genModel.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o.d ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o.d ${OBJECTDIR}/_ext/564489790/add_fpreq.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o.d ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o.d ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o.d ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o.d ${OBJECTDIR}/_ext/1408189694/add.o.d ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o.d ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o.d ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o.d ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o.d ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o.d ${OBJECTDIR}/_ext/1408189694/avgpooling.o.d ${OBJECTDIR}/_ext/1408189694/concat_ch.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o.d ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o.d ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o.d ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o.d ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o.d ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o.d ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o.d ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o.d ${OBJECTDIR}/_ext/1408189694/element_mult.o.d ${OBJECTDIR}/_ext/1408189694/fully_connected.o.d ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o.d ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o.d ${OBJECTDIR}/_ext/1408189694/maxpooling.o.d ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o.d ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o.d ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o.d ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o.d ${OBJECTDIR}/_ext/1408189694/stable_softmax.o.d ${OBJECTDIR}/_ext/1408189694/upsample_byte.o.d ${OBJECTDIR}/_ext/1360937237/app_ml.o.d ${OBJECTDIR}/_ext/1360937237/main.o.d ${OBJECTDIR}/_ext/1360937237/camera_capture.o.d ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o.d ${OBJECTDIR}/_ext/1360937237/ov7670.o.d ${OBJECTDIR}/_ext/1360937237/app.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o ${OBJECTDIR}/_ext/1984496892/plib_clock.o ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o ${OBJECTDIR}/_ext/1865161661/plib_dmac.o ${OBJECTDIR}/_ext/60167341/plib_eic.o ${OBJECTDIR}/_ext/1986646378/plib_evsys.o ${OBJECTDIR}/_ext/1865468468/plib_nvic.o ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o ${OBJECTDIR}/_ext/1865521619/plib_port.o ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o ${OBJECTDIR}/_ext/829342655/plib_tc0.o ${OBJECTDIR}/_ext/163028504/xc32_monitor.o ${OBJECTDIR}/_ext/1014039709/sys_cache.o ${OBJECTDIR}/_ext/1881668453/sys_int.o ${OBJECTDIR}/_ext/308758920/usb_device.o ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o ${OBJECTDIR}/_ext/1171490990/initialization.o ${OBJECTDIR}/_ext/1171490990/interrupts.o ${OBJECTDIR}/_ext/1171490990/exceptions.o ${OBJECTDIR}/_ext/1171490990/startup_xc32.o ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o ${OBJECTDIR}/_ext/1171490990/tasks.o ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o ${OBJECTDIR}/_ext/1360937237/power_mgmt.o ${OBJECTDIR}/_ext/1360937237/img_preprocess.o ${OBJECTDIR}/_ext/2044522182/genModel.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o ${OBJECTDIR}/_ext/564489790/add_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o ${OBJECTDIR}/_ext/1408189694/add.o ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o ${OBJECTDIR}/_ext/1408189694/avgpooling.o ${OBJECTDIR}/_ext/1408189694/concat_ch.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o ${OBJECTDIR}/_ext/1408189694/element_mult.o ${OBJECTDIR}/_ext/1408189694/fully_connected.o ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o ${OBJECTDIR}/_ext/1408189694/maxpooling.o ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o ${OBJECTDIR}/_ext/1408189694/stable_softmax.o ${OBJECTDIR}/_ext/1408189694/upsample_byte.o ${OBJECTDIR}/_ext/1360937237/app_ml.o ${OBJECTDIR}/_ext/1360937237/main.o ${OBJECTDIR}/_ext/1360937237/camera_capture.o ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o ${OBJECTDIR}/_ext/1360937237/ov7670.o ${OBJECTDIR}/_ext/1360937237/app.o

# Source Files
SOURCEFILES=../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1.c ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1_device.c ../src/config/default/peripheral/clock/plib_clock.c ../src/config/default/peripheral/cmcc/plib_cmcc.c ../src/config/default/peripheral/dmac/plib_dmac.c ../src/config/default/peripheral/eic/plib_eic.c ../src/config/default/peripheral/evsys/plib_evsys.c ../src/config/default/peripheral/nvic/plib_nvic.c ../src/config/default/peripheral/nvmctrl/plib_nvmctrl.c ../src/config/default/peripheral/port/plib_port.c ../src/config/default/peripheral/sercom/i2c_master/plib_sercom3_i2c_master.c ../src/config/default/peripheral/sercom/usart/plib_sercom2_usart.c ../src/config/default/peripheral/tc/plib_tc0.c ../src/config/default/stdio/xc32_monitor.c ../src/config/default/system/cache/sys_cache.c ../src/config/default/system/int/src/sys_int.c ../src/config/default/usb/src/usb_device.c ../src/config/default/usb/src/usb_device_cdc.c ../src/config/default/usb/src/usb_device_cdc_acm.c ../src/config/default/usb/src/usb_device_endpoint_functions.c ../src/config/default/initialization.c ../src/config/default/interrupts.c ../src/config/default/exceptions.c ../src/config/default/startup_xc32.c ../src/config/default/libc_syscalls.c ../src/config/default/tasks.c ../src/config/default/usb_device_init_data.c ../src/power_mgmt.c ../src/img_preprocess.c ../src/TinyEngine/codegen/Source/genModel.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.c ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.c ../src/TinyEngine/src/kernels/fp_requantize_op/add_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch8_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch16_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch24_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch48_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask_partialCH.c ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.c ../src/TinyEngine/src/kernels/fp_requantize_op/mat_mul_kernels_fpreq.c ../src/TinyEngine/src/kernels/int_forward_op/add.c ../src/TinyEngine/src/kernels/int_forward_op/arm_convolve_s8_4col.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel3_input3_s8_s16.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.c ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.c ../src/TinyEngine/src/kernels/int_forward_op/avgpooling.c ../src/TinyEngine/src/kernels/int_forward_op/concat_ch.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_SRAM.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch8.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch16.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch24.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch48.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_kbuf.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_oddch.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_skip_pad.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel2x3_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_stride1_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3x2_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride1_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride2_pad1.c ../src/TinyEngine/src/kernels/int_forward_op/element_mult.c ../src/TinyEngine/src/kernels/int_forward_op/fully_connected.c ../src/TinyEngine/src/kernels/int_forward_op/mat_mul_fp.c ../src/TinyEngine/src/kernels/int_forward_op/mat_mult_kernels.c ../src/TinyEngine/src/kernels/int_forward_op/maxpooling.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_convolve_s8_kernel3_inputch3_stride2.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.c ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.c ../src/TinyEngine/src/kernels/int_forward_op/stable_softmax.c ../src/TinyEngine/src/kernels/int_forward_op/upsample_byte.c ../src/app_ml.cpp ../src/main.c ../src/camera_capture.c ../src/camera_hal_same54.c ../src/ov7670.c ../src/app.c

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
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=ATSAME54P20A
MP_LINKER_FILE_OPTION=,--script="..\src\config\default\ATSAME54P20A.ld"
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
${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o: ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1.c  .generated_files/flags/default/31d5d2ed6913a0119f05485eca31d9dd54c1b412 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/818654064" 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o.d 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o.d" -o ${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o: ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1_device.c  .generated_files/flags/default/5e5c8cd26d792e5c540ebf2be4154dfcf1336360 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/818654064" 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o.d 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o.d" -o ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1_device.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1984496892/plib_clock.o: ../src/config/default/peripheral/clock/plib_clock.c  .generated_files/flags/default/7fa428b495f38079b26974c58fa81e277ba9050f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1984496892" 
	@${RM} ${OBJECTDIR}/_ext/1984496892/plib_clock.o.d 
	@${RM} ${OBJECTDIR}/_ext/1984496892/plib_clock.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1984496892/plib_clock.o.d" -o ${OBJECTDIR}/_ext/1984496892/plib_clock.o ../src/config/default/peripheral/clock/plib_clock.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865131932/plib_cmcc.o: ../src/config/default/peripheral/cmcc/plib_cmcc.c  .generated_files/flags/default/5f69798ede28da20427bec3ac797676258728e8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865131932" 
	@${RM} ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865131932/plib_cmcc.o.d" -o ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o ../src/config/default/peripheral/cmcc/plib_cmcc.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865161661/plib_dmac.o: ../src/config/default/peripheral/dmac/plib_dmac.c  .generated_files/flags/default/e09a46bed38c09125301266c84442c6886773002 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865161661" 
	@${RM} ${OBJECTDIR}/_ext/1865161661/plib_dmac.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865161661/plib_dmac.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865161661/plib_dmac.o.d" -o ${OBJECTDIR}/_ext/1865161661/plib_dmac.o ../src/config/default/peripheral/dmac/plib_dmac.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/60167341/plib_eic.o: ../src/config/default/peripheral/eic/plib_eic.c  .generated_files/flags/default/867d41a6f18c659e0a9a35a4a5b006ac9730ae07 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/60167341" 
	@${RM} ${OBJECTDIR}/_ext/60167341/plib_eic.o.d 
	@${RM} ${OBJECTDIR}/_ext/60167341/plib_eic.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/60167341/plib_eic.o.d" -o ${OBJECTDIR}/_ext/60167341/plib_eic.o ../src/config/default/peripheral/eic/plib_eic.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1986646378/plib_evsys.o: ../src/config/default/peripheral/evsys/plib_evsys.c  .generated_files/flags/default/4d466e1ae507d0a5fd5e31e6302716d3e0b19e8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1986646378" 
	@${RM} ${OBJECTDIR}/_ext/1986646378/plib_evsys.o.d 
	@${RM} ${OBJECTDIR}/_ext/1986646378/plib_evsys.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1986646378/plib_evsys.o.d" -o ${OBJECTDIR}/_ext/1986646378/plib_evsys.o ../src/config/default/peripheral/evsys/plib_evsys.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865468468/plib_nvic.o: ../src/config/default/peripheral/nvic/plib_nvic.c  .generated_files/flags/default/361b1fb75cc8542835602e65d16531381c7e375a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865468468" 
	@${RM} ${OBJECTDIR}/_ext/1865468468/plib_nvic.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865468468/plib_nvic.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865468468/plib_nvic.o.d" -o ${OBJECTDIR}/_ext/1865468468/plib_nvic.o ../src/config/default/peripheral/nvic/plib_nvic.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o: ../src/config/default/peripheral/nvmctrl/plib_nvmctrl.c  .generated_files/flags/default/31d7db9e0f54dea96d7c7b6b37b5e5df6408699 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1593096446" 
	@${RM} ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o.d 
	@${RM} ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o.d" -o ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o ../src/config/default/peripheral/nvmctrl/plib_nvmctrl.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865521619/plib_port.o: ../src/config/default/peripheral/port/plib_port.c  .generated_files/flags/default/1a4dfab453db9c1fc1c336c77130e3f4a93df7fd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865521619" 
	@${RM} ${OBJECTDIR}/_ext/1865521619/plib_port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865521619/plib_port.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865521619/plib_port.o.d" -o ${OBJECTDIR}/_ext/1865521619/plib_port.o ../src/config/default/peripheral/port/plib_port.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o: ../src/config/default/peripheral/sercom/i2c_master/plib_sercom3_i2c_master.c  .generated_files/flags/default/645bdf38f963e29df75d1f91aa4259390e3d0c78 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/508257091" 
	@${RM} ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o.d 
	@${RM} ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o.d" -o ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o ../src/config/default/peripheral/sercom/i2c_master/plib_sercom3_i2c_master.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o: ../src/config/default/peripheral/sercom/usart/plib_sercom2_usart.c  .generated_files/flags/default/26795d76b75389ea87437815cac6f46080367a64 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/504274921" 
	@${RM} ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o.d 
	@${RM} ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o.d" -o ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o ../src/config/default/peripheral/sercom/usart/plib_sercom2_usart.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/829342655/plib_tc0.o: ../src/config/default/peripheral/tc/plib_tc0.c  .generated_files/flags/default/ab3dfefa9d7dd97f6e7edb38716fcc99db73f82b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/829342655" 
	@${RM} ${OBJECTDIR}/_ext/829342655/plib_tc0.o.d 
	@${RM} ${OBJECTDIR}/_ext/829342655/plib_tc0.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/829342655/plib_tc0.o.d" -o ${OBJECTDIR}/_ext/829342655/plib_tc0.o ../src/config/default/peripheral/tc/plib_tc0.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/163028504/xc32_monitor.o: ../src/config/default/stdio/xc32_monitor.c  .generated_files/flags/default/12ca099033901d2b3f05c5827cbc6638229670f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/163028504" 
	@${RM} ${OBJECTDIR}/_ext/163028504/xc32_monitor.o.d 
	@${RM} ${OBJECTDIR}/_ext/163028504/xc32_monitor.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/163028504/xc32_monitor.o.d" -o ${OBJECTDIR}/_ext/163028504/xc32_monitor.o ../src/config/default/stdio/xc32_monitor.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1014039709/sys_cache.o: ../src/config/default/system/cache/sys_cache.c  .generated_files/flags/default/421d49894c001c7362438a10299f686e92e9e375 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1014039709" 
	@${RM} ${OBJECTDIR}/_ext/1014039709/sys_cache.o.d 
	@${RM} ${OBJECTDIR}/_ext/1014039709/sys_cache.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1014039709/sys_cache.o.d" -o ${OBJECTDIR}/_ext/1014039709/sys_cache.o ../src/config/default/system/cache/sys_cache.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1881668453/sys_int.o: ../src/config/default/system/int/src/sys_int.c  .generated_files/flags/default/ecd8023606f8456154a2f992cfadcfe73530d82a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1881668453" 
	@${RM} ${OBJECTDIR}/_ext/1881668453/sys_int.o.d 
	@${RM} ${OBJECTDIR}/_ext/1881668453/sys_int.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1881668453/sys_int.o.d" -o ${OBJECTDIR}/_ext/1881668453/sys_int.o ../src/config/default/system/int/src/sys_int.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device.o: ../src/config/default/usb/src/usb_device.c  .generated_files/flags/default/766ee8b7d578cee3dce1f71f3c79f48756a980dc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device.o ../src/config/default/usb/src/usb_device.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device_cdc.o: ../src/config/default/usb/src/usb_device_cdc.c  .generated_files/flags/default/3d565269ad8502a6dc697c2fcebf94c938a10f76 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device_cdc.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o ../src/config/default/usb/src/usb_device_cdc.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o: ../src/config/default/usb/src/usb_device_cdc_acm.c  .generated_files/flags/default/b7620f1c530c9d5e90e89380b86f409957e2dfc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o ../src/config/default/usb/src/usb_device_cdc_acm.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o: ../src/config/default/usb/src/usb_device_endpoint_functions.c  .generated_files/flags/default/45f33d3fa00f699bb0c0bbd3689b080ec452cb0f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o ../src/config/default/usb/src/usb_device_endpoint_functions.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/initialization.o: ../src/config/default/initialization.c  .generated_files/flags/default/3bd4c63b977043eb75384aa943e7eb70e17e19a2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/initialization.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/initialization.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/initialization.o.d" -o ${OBJECTDIR}/_ext/1171490990/initialization.o ../src/config/default/initialization.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/interrupts.o: ../src/config/default/interrupts.c  .generated_files/flags/default/e7b5c4d0d7163b1fdaf7b178009f679682df8740 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/interrupts.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/interrupts.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/interrupts.o.d" -o ${OBJECTDIR}/_ext/1171490990/interrupts.o ../src/config/default/interrupts.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/exceptions.o: ../src/config/default/exceptions.c  .generated_files/flags/default/840b2ca82a003715792fe09c6f03e0eef912cc57 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/exceptions.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/exceptions.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/exceptions.o.d" -o ${OBJECTDIR}/_ext/1171490990/exceptions.o ../src/config/default/exceptions.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/startup_xc32.o: ../src/config/default/startup_xc32.c  .generated_files/flags/default/99b3efb8c6f1aa1985fe98c2f6d8b0f960d5eb3e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/startup_xc32.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/startup_xc32.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/startup_xc32.o.d" -o ${OBJECTDIR}/_ext/1171490990/startup_xc32.o ../src/config/default/startup_xc32.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/libc_syscalls.o: ../src/config/default/libc_syscalls.c  .generated_files/flags/default/29df44e699cebe6ae5905d64b97d5f56e170b54f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/libc_syscalls.o.d" -o ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o ../src/config/default/libc_syscalls.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/tasks.o: ../src/config/default/tasks.c  .generated_files/flags/default/80cc6517d7152eb8bed2179e2c9524b9a89b92c3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/tasks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/tasks.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/tasks.o.d" -o ${OBJECTDIR}/_ext/1171490990/tasks.o ../src/config/default/tasks.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o: ../src/config/default/usb_device_init_data.c  .generated_files/flags/default/10173b52e0561f8156fd49c4a1e437d1835e10ab .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o.d" -o ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o ../src/config/default/usb_device_init_data.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/power_mgmt.o: ../src/power_mgmt.c  .generated_files/flags/default/1bee10f37af96495913eaac3bec4c6bb26a0d090 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/power_mgmt.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/power_mgmt.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/power_mgmt.o.d" -o ${OBJECTDIR}/_ext/1360937237/power_mgmt.o ../src/power_mgmt.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/img_preprocess.o: ../src/img_preprocess.c  .generated_files/flags/default/d1ad92f851490daa3b544612e1a812d15a275768 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/img_preprocess.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/img_preprocess.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/img_preprocess.o.d" -o ${OBJECTDIR}/_ext/1360937237/img_preprocess.o ../src/img_preprocess.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/genModel.o: ../src/TinyEngine/codegen/Source/genModel.c  .generated_files/flags/default/3b0ce6b385e1c0938adc23061ac494f95ceab434 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/genModel.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/genModel.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/genModel.o.d" -o ${OBJECTDIR}/_ext/2044522182/genModel.o ../src/TinyEngine/codegen/Source/genModel.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.c  .generated_files/flags/default/5544d918e592288bf758d1eff5e6dfc165a90fb3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/22d8e62f20eb546a49a6c13d0d398fb662f85db6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/df9bbe7f35c9bb62f01059d439ad9576b87f8950 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.c  .generated_files/flags/default/d987068d7ff2290d211f43fd5ed00b6692625169 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/71624e50acfd7ddff7d934720742b0f2bad62199 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/135aa595f50db3ab235c2cee9fc1237ad781d6ed .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.c  .generated_files/flags/default/b01229f729d060ffe48803e05b19f7c11660797e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/6944ee57ac1676f29fa6133adc8d283bba3d874f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/b37c1528c747d21e9cee00d76bb1695865584c18 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.c  .generated_files/flags/default/ff82fa189f068e62e46d5930cbc7ebfbfea8a5e2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/493471487dedca091514810d2dc61687133da393 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/947142b1de8aab9f0a0d50f3d457d441fc1e956c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.c  .generated_files/flags/default/bcf7c9d1a904ef7b5b934195727157588ac8a821 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/6f157dd56658711e2ed4dba17093da9d50acb973 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/68094871bc32ab37b6918e3c3f5953d7e66420a2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.c  .generated_files/flags/default/1d17e0d83516cfea85d764907cfc034969d97041 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/41af9af84975a6535fab6286746655d2d2896857 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/d79bb3e8c1e57d4eaa7b5cc90a17fbc556388c34 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/add_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/add_fpreq.c  .generated_files/flags/default/9e29050e106b42d6a8486e2f2e956d760898052b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/add_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/add_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/add_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/add_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/add_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch8_fpreq.c  .generated_files/flags/default/27fb8b89d0a9f24a8bdb7c12a1274a3f0ee5bdd1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch8_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch16_fpreq.c  .generated_files/flags/default/a40e43822eeaf3a0f2f8e7df2370aa7bc4814db7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch16_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch24_fpreq.c  .generated_files/flags/default/b56ee3fa4a6434e48dba73ee63f5bb36714f8f2d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch24_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch48_fpreq.c  .generated_files/flags/default/3513d5e422a0aad85a877e6f77d628d67e7c8f91 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch48_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq.c  .generated_files/flags/default/7f909c77be2ee223598138247a07b3fa0a8f35dd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c  .generated_files/flags/default/513eb7c71f75f9bd0fc534bee0601caf5ce76fbe .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask.c  .generated_files/flags/default/c98ad7c0b0ea22622bbf70062700c03579283943 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask_partialCH.c  .generated_files/flags/default/1dc1ed5c3d5a783d31fc92c9e0aa2050c781c082 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask_partialCH.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.c  .generated_files/flags/default/b825cd46056c5a2de82a2aa76770491d3496e724 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/mat_mul_kernels_fpreq.c  .generated_files/flags/default/856c32a527d0983b30f5417508b61a8a780cd818 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/mat_mul_kernels_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/add.o: ../src/TinyEngine/src/kernels/int_forward_op/add.c  .generated_files/flags/default/4e98480ca06565f2a5dff89ab1270b80c73b5133 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/add.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/add.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/add.o.d" -o ${OBJECTDIR}/_ext/1408189694/add.o ../src/TinyEngine/src/kernels/int_forward_op/add.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_convolve_s8_4col.c  .generated_files/flags/default/5cb02a81f251761f230799040cddda37b54598cd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o ../src/TinyEngine/src/kernels/int_forward_op/arm_convolve_s8_4col.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel3_input3_s8_s16.c  .generated_files/flags/default/b992a13be5c1566a06d52d2e55811fcd098874ec .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel3_input3_s8_s16.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16.c  .generated_files/flags/default/ecb04f2a0ffa3969818ef722c0f7a0ee0b44550b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.c  .generated_files/flags/default/979db3d7ab204c3a59f97c03331bed780c052e4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.c  .generated_files/flags/default/e21f9255c273cdb471443292cf633d69396d223f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/avgpooling.o: ../src/TinyEngine/src/kernels/int_forward_op/avgpooling.c  .generated_files/flags/default/cb30465b167544275a2623c0f1bb72a176d4fb14 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/avgpooling.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/avgpooling.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/avgpooling.o.d" -o ${OBJECTDIR}/_ext/1408189694/avgpooling.o ../src/TinyEngine/src/kernels/int_forward_op/avgpooling.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/concat_ch.o: ../src/TinyEngine/src/kernels/int_forward_op/concat_ch.c  .generated_files/flags/default/69248fd867e471dc4f2f123cb9f2e5db56e0c702 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/concat_ch.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/concat_ch.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/concat_ch.o.d" -o ${OBJECTDIR}/_ext/1408189694/concat_ch.o ../src/TinyEngine/src/kernels/int_forward_op/concat_ch.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8.c  .generated_files/flags/default/e4daee27a3c7feb828460bf9aac08bae4c7f730a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_SRAM.c  .generated_files/flags/default/2387d1abb55000408bd2da7bc07987622da3cfcb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_SRAM.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch8.c  .generated_files/flags/default/f3e9b4ff2132ef8a33cb5481f9e8bebaa2b9c462 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch8.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch16.c  .generated_files/flags/default/68675f16648c190b8518f40f1af7f863b64078b1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch16.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch24.c  .generated_files/flags/default/d23bd0414240f79df315020865c8b75696ab0b5e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch24.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch48.c  .generated_files/flags/default/9b2890557fa7469c825f3e6b2fc3b73eb277923d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch48.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_kbuf.c  .generated_files/flags/default/3fe5c225da7b17a3873cd7b5895e12f800024b95 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_kbuf.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_oddch.c  .generated_files/flags/default/6d85049df9fbd1bfe95d01e874e6b15297531e1e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_oddch.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_skip_pad.c  .generated_files/flags/default/4685c42088a526cb527d6fd0718378aaf153ad8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_skip_pad.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel2x3_inputch3_stride2_pad1.c  .generated_files/flags/default/379120a423ca1e38b8f2e6328a508e6c128299ca .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel2x3_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_inputch3_stride2_pad1.c  .generated_files/flags/default/c26a349746a16717143df9e147ac10ab1733f71a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_stride1_pad1.c  .generated_files/flags/default/ac862ac16e4c3c350bf3c0bac68e7a68e6d50c8d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_stride1_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3x2_inputch3_stride2_pad1.c  .generated_files/flags/default/3338d17f79351b14cabe99c99aa2e9219c50b19d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3x2_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride1_pad1.c  .generated_files/flags/default/58a0efd09fec30482bfec5d6d7e754131547cc8b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride1_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride2_pad1.c  .generated_files/flags/default/4decbd887dbee155bbbb7c002988fcdc1eed087d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/element_mult.o: ../src/TinyEngine/src/kernels/int_forward_op/element_mult.c  .generated_files/flags/default/3326bd2303f82534ee5a95353a02ed89ac746dfc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/element_mult.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/element_mult.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/element_mult.o.d" -o ${OBJECTDIR}/_ext/1408189694/element_mult.o ../src/TinyEngine/src/kernels/int_forward_op/element_mult.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/fully_connected.o: ../src/TinyEngine/src/kernels/int_forward_op/fully_connected.c  .generated_files/flags/default/2ca3f7c1dc8314f14ca935511ef6c6a215fcae8b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/fully_connected.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/fully_connected.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/fully_connected.o.d" -o ${OBJECTDIR}/_ext/1408189694/fully_connected.o ../src/TinyEngine/src/kernels/int_forward_op/fully_connected.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o: ../src/TinyEngine/src/kernels/int_forward_op/mat_mul_fp.c  .generated_files/flags/default/f6dbf0378141b65f9706e1b43c8ec11fad920cd5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o.d" -o ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o ../src/TinyEngine/src/kernels/int_forward_op/mat_mul_fp.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o: ../src/TinyEngine/src/kernels/int_forward_op/mat_mult_kernels.c  .generated_files/flags/default/5596e28f2c2244d050fbbe0abb49bd0a42773b95 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o.d" -o ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o ../src/TinyEngine/src/kernels/int_forward_op/mat_mult_kernels.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/maxpooling.o: ../src/TinyEngine/src/kernels/int_forward_op/maxpooling.c  .generated_files/flags/default/3b0a1df1aa75ce12b280331ed695a39f86ed1489 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/maxpooling.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/maxpooling.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/maxpooling.o.d" -o ${OBJECTDIR}/_ext/1408189694/maxpooling.o ../src/TinyEngine/src/kernels/int_forward_op/maxpooling.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_convolve_s8_kernel3_inputch3_stride2.c  .generated_files/flags/default/f0e936ac0da0856668587cef2bdfd6d805c311bc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_convolve_s8_kernel3_inputch3_stride2.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.c  .generated_files/flags/default/8599dd94341ee031a1bbda39d83613c3bb0f65f1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.c  .generated_files/flags/default/d96856cac0033fe70825c689e860d25c55111566 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.c  .generated_files/flags/default/370abf7046d00f4faaa59ab88a419a2a6f622300 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/stable_softmax.o: ../src/TinyEngine/src/kernels/int_forward_op/stable_softmax.c  .generated_files/flags/default/bd2769c62b9249e3b8488fad2d842a31000df429 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/stable_softmax.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/stable_softmax.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/stable_softmax.o.d" -o ${OBJECTDIR}/_ext/1408189694/stable_softmax.o ../src/TinyEngine/src/kernels/int_forward_op/stable_softmax.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/upsample_byte.o: ../src/TinyEngine/src/kernels/int_forward_op/upsample_byte.c  .generated_files/flags/default/3f3c70cd574feaaaaf7b23eb3ef1b38b282a6626 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/upsample_byte.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/upsample_byte.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/upsample_byte.o.d" -o ${OBJECTDIR}/_ext/1408189694/upsample_byte.o ../src/TinyEngine/src/kernels/int_forward_op/upsample_byte.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/main.o: ../src/main.c  .generated_files/flags/default/a12471bba3e97b0053cae01c31556e70a28af367 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/main.o.d" -o ${OBJECTDIR}/_ext/1360937237/main.o ../src/main.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/camera_capture.o: ../src/camera_capture.c  .generated_files/flags/default/8ccd4945c5a5908da3b00f39bd32d57aa0438497 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_capture.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_capture.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/camera_capture.o.d" -o ${OBJECTDIR}/_ext/1360937237/camera_capture.o ../src/camera_capture.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o: ../src/camera_hal_same54.c  .generated_files/flags/default/435602754791191765c9d7fca478713cd2f9dace .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o.d" -o ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o ../src/camera_hal_same54.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/ov7670.o: ../src/ov7670.c  .generated_files/flags/default/5a7cc369ada8f662d528e39872a5d0f2c8cee56a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/ov7670.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/ov7670.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/ov7670.o.d" -o ${OBJECTDIR}/_ext/1360937237/ov7670.o ../src/ov7670.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/app.o: ../src/app.c  .generated_files/flags/default/9514529e6ba4e43c2ffb331408d2b609df02c0c6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/app.o.d" -o ${OBJECTDIR}/_ext/1360937237/app.o ../src/app.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
else
${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o: ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1.c  .generated_files/flags/default/89fa113026e38691d186beb76feb1db33de4c927 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/818654064" 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o.d 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o.d" -o ${OBJECTDIR}/_ext/818654064/drv_usbfsv1.o ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o: ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1_device.c  .generated_files/flags/default/91ec109468dee1b64478825d4886e2ff83e5b9e5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/818654064" 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o.d 
	@${RM} ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o.d" -o ${OBJECTDIR}/_ext/818654064/drv_usbfsv1_device.o ../src/config/default/driver/usb/usbfsv1/src/drv_usbfsv1_device.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1984496892/plib_clock.o: ../src/config/default/peripheral/clock/plib_clock.c  .generated_files/flags/default/67d717181310ac204fac1f9d9b33cef0ac0537de .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1984496892" 
	@${RM} ${OBJECTDIR}/_ext/1984496892/plib_clock.o.d 
	@${RM} ${OBJECTDIR}/_ext/1984496892/plib_clock.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1984496892/plib_clock.o.d" -o ${OBJECTDIR}/_ext/1984496892/plib_clock.o ../src/config/default/peripheral/clock/plib_clock.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865131932/plib_cmcc.o: ../src/config/default/peripheral/cmcc/plib_cmcc.c  .generated_files/flags/default/2ef37b55225602d83b8e629223d88eaec4f1d70c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865131932" 
	@${RM} ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865131932/plib_cmcc.o.d" -o ${OBJECTDIR}/_ext/1865131932/plib_cmcc.o ../src/config/default/peripheral/cmcc/plib_cmcc.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865161661/plib_dmac.o: ../src/config/default/peripheral/dmac/plib_dmac.c  .generated_files/flags/default/b67ded075452f15821de4e364798ee057f4f7fce .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865161661" 
	@${RM} ${OBJECTDIR}/_ext/1865161661/plib_dmac.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865161661/plib_dmac.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865161661/plib_dmac.o.d" -o ${OBJECTDIR}/_ext/1865161661/plib_dmac.o ../src/config/default/peripheral/dmac/plib_dmac.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/60167341/plib_eic.o: ../src/config/default/peripheral/eic/plib_eic.c  .generated_files/flags/default/13e2c4b4e645c07c50248315c9e84f39a8e2ef29 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/60167341" 
	@${RM} ${OBJECTDIR}/_ext/60167341/plib_eic.o.d 
	@${RM} ${OBJECTDIR}/_ext/60167341/plib_eic.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/60167341/plib_eic.o.d" -o ${OBJECTDIR}/_ext/60167341/plib_eic.o ../src/config/default/peripheral/eic/plib_eic.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1986646378/plib_evsys.o: ../src/config/default/peripheral/evsys/plib_evsys.c  .generated_files/flags/default/c4f5d6d32c016ac4be1096ff9ce92a49b845156d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1986646378" 
	@${RM} ${OBJECTDIR}/_ext/1986646378/plib_evsys.o.d 
	@${RM} ${OBJECTDIR}/_ext/1986646378/plib_evsys.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1986646378/plib_evsys.o.d" -o ${OBJECTDIR}/_ext/1986646378/plib_evsys.o ../src/config/default/peripheral/evsys/plib_evsys.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865468468/plib_nvic.o: ../src/config/default/peripheral/nvic/plib_nvic.c  .generated_files/flags/default/69b9772e0122f48693a5b041f2284f7d9b114e40 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865468468" 
	@${RM} ${OBJECTDIR}/_ext/1865468468/plib_nvic.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865468468/plib_nvic.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865468468/plib_nvic.o.d" -o ${OBJECTDIR}/_ext/1865468468/plib_nvic.o ../src/config/default/peripheral/nvic/plib_nvic.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o: ../src/config/default/peripheral/nvmctrl/plib_nvmctrl.c  .generated_files/flags/default/beb751cfeace2f4c7c2a8f15d051197e661701b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1593096446" 
	@${RM} ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o.d 
	@${RM} ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o.d" -o ${OBJECTDIR}/_ext/1593096446/plib_nvmctrl.o ../src/config/default/peripheral/nvmctrl/plib_nvmctrl.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1865521619/plib_port.o: ../src/config/default/peripheral/port/plib_port.c  .generated_files/flags/default/5271138dc6ec22a28c0ebcd601a9788de7d6232b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1865521619" 
	@${RM} ${OBJECTDIR}/_ext/1865521619/plib_port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1865521619/plib_port.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1865521619/plib_port.o.d" -o ${OBJECTDIR}/_ext/1865521619/plib_port.o ../src/config/default/peripheral/port/plib_port.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o: ../src/config/default/peripheral/sercom/i2c_master/plib_sercom3_i2c_master.c  .generated_files/flags/default/4a28bdf8ce128a73d768a091ef794a9f64ad45ab .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/508257091" 
	@${RM} ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o.d 
	@${RM} ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o.d" -o ${OBJECTDIR}/_ext/508257091/plib_sercom3_i2c_master.o ../src/config/default/peripheral/sercom/i2c_master/plib_sercom3_i2c_master.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o: ../src/config/default/peripheral/sercom/usart/plib_sercom2_usart.c  .generated_files/flags/default/8cce49422e7938ef9a6e47ba85dd37e93acf1a2c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/504274921" 
	@${RM} ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o.d 
	@${RM} ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o.d" -o ${OBJECTDIR}/_ext/504274921/plib_sercom2_usart.o ../src/config/default/peripheral/sercom/usart/plib_sercom2_usart.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/829342655/plib_tc0.o: ../src/config/default/peripheral/tc/plib_tc0.c  .generated_files/flags/default/962e39d34bc745b36fdecd82334551a11e26f77f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/829342655" 
	@${RM} ${OBJECTDIR}/_ext/829342655/plib_tc0.o.d 
	@${RM} ${OBJECTDIR}/_ext/829342655/plib_tc0.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/829342655/plib_tc0.o.d" -o ${OBJECTDIR}/_ext/829342655/plib_tc0.o ../src/config/default/peripheral/tc/plib_tc0.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/163028504/xc32_monitor.o: ../src/config/default/stdio/xc32_monitor.c  .generated_files/flags/default/ab468a0d98b6684450f318f7cd2e37702adc8aaa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/163028504" 
	@${RM} ${OBJECTDIR}/_ext/163028504/xc32_monitor.o.d 
	@${RM} ${OBJECTDIR}/_ext/163028504/xc32_monitor.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/163028504/xc32_monitor.o.d" -o ${OBJECTDIR}/_ext/163028504/xc32_monitor.o ../src/config/default/stdio/xc32_monitor.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1014039709/sys_cache.o: ../src/config/default/system/cache/sys_cache.c  .generated_files/flags/default/352c2a0e762fe40a4790e01054e91bed58b9855d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1014039709" 
	@${RM} ${OBJECTDIR}/_ext/1014039709/sys_cache.o.d 
	@${RM} ${OBJECTDIR}/_ext/1014039709/sys_cache.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1014039709/sys_cache.o.d" -o ${OBJECTDIR}/_ext/1014039709/sys_cache.o ../src/config/default/system/cache/sys_cache.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1881668453/sys_int.o: ../src/config/default/system/int/src/sys_int.c  .generated_files/flags/default/2b1e2beaf54137d9afdec329cafaf85da058cf45 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1881668453" 
	@${RM} ${OBJECTDIR}/_ext/1881668453/sys_int.o.d 
	@${RM} ${OBJECTDIR}/_ext/1881668453/sys_int.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1881668453/sys_int.o.d" -o ${OBJECTDIR}/_ext/1881668453/sys_int.o ../src/config/default/system/int/src/sys_int.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device.o: ../src/config/default/usb/src/usb_device.c  .generated_files/flags/default/49446f4a3697ffa8b77f4d8960425b800764bf53 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device.o ../src/config/default/usb/src/usb_device.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device_cdc.o: ../src/config/default/usb/src/usb_device_cdc.c  .generated_files/flags/default/439112f03f838aca2fca75dfa057a3e5b8eab31c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device_cdc.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device_cdc.o ../src/config/default/usb/src/usb_device_cdc.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o: ../src/config/default/usb/src/usb_device_cdc_acm.c  .generated_files/flags/default/cc37c08b600be104365c03f108f40e70f296b699 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device_cdc_acm.o ../src/config/default/usb/src/usb_device_cdc_acm.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o: ../src/config/default/usb/src/usb_device_endpoint_functions.c  .generated_files/flags/default/f83dec2333f1f6fdc17148d098d48c25d3070cd1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/308758920" 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o.d 
	@${RM} ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o.d" -o ${OBJECTDIR}/_ext/308758920/usb_device_endpoint_functions.o ../src/config/default/usb/src/usb_device_endpoint_functions.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/initialization.o: ../src/config/default/initialization.c  .generated_files/flags/default/3eefd7d71f4eb97c96d055301b2e678b6c195b41 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/initialization.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/initialization.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/initialization.o.d" -o ${OBJECTDIR}/_ext/1171490990/initialization.o ../src/config/default/initialization.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/interrupts.o: ../src/config/default/interrupts.c  .generated_files/flags/default/dceadbbee7c4984cb2e902ee0f12a33f1de30e81 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/interrupts.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/interrupts.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/interrupts.o.d" -o ${OBJECTDIR}/_ext/1171490990/interrupts.o ../src/config/default/interrupts.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/exceptions.o: ../src/config/default/exceptions.c  .generated_files/flags/default/67d36794ed257f28f5c1f4d59b3d5810b4a25007 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/exceptions.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/exceptions.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/exceptions.o.d" -o ${OBJECTDIR}/_ext/1171490990/exceptions.o ../src/config/default/exceptions.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/startup_xc32.o: ../src/config/default/startup_xc32.c  .generated_files/flags/default/d4d9e58720f75646acf6a4d13bdd30e66a714fd4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/startup_xc32.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/startup_xc32.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/startup_xc32.o.d" -o ${OBJECTDIR}/_ext/1171490990/startup_xc32.o ../src/config/default/startup_xc32.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/libc_syscalls.o: ../src/config/default/libc_syscalls.c  .generated_files/flags/default/55941aa5410d404c8d7e4513cf1f6821430b4fe5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/libc_syscalls.o.d" -o ${OBJECTDIR}/_ext/1171490990/libc_syscalls.o ../src/config/default/libc_syscalls.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/tasks.o: ../src/config/default/tasks.c  .generated_files/flags/default/a3a6060caa243313f50837c9afd2f538a27bd8f8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/tasks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/tasks.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/tasks.o.d" -o ${OBJECTDIR}/_ext/1171490990/tasks.o ../src/config/default/tasks.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o: ../src/config/default/usb_device_init_data.c  .generated_files/flags/default/9cd9b35b6827302434cad17da07696caa49d56ac .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1171490990" 
	@${RM} ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o.d 
	@${RM} ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o.d" -o ${OBJECTDIR}/_ext/1171490990/usb_device_init_data.o ../src/config/default/usb_device_init_data.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/power_mgmt.o: ../src/power_mgmt.c  .generated_files/flags/default/f1f90f3914fba6e7ce03dcaeb573f6509405c311 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/power_mgmt.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/power_mgmt.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/power_mgmt.o.d" -o ${OBJECTDIR}/_ext/1360937237/power_mgmt.o ../src/power_mgmt.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/img_preprocess.o: ../src/img_preprocess.c  .generated_files/flags/default/8c3a7c6d814de532049d7fee31555fb484253547 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/img_preprocess.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/img_preprocess.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/img_preprocess.o.d" -o ${OBJECTDIR}/_ext/1360937237/img_preprocess.o ../src/img_preprocess.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/genModel.o: ../src/TinyEngine/codegen/Source/genModel.c  .generated_files/flags/default/cf37a66e5f1a0431a48af8fe672c325658d5b97e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/genModel.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/genModel.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/genModel.o.d" -o ${OBJECTDIR}/_ext/2044522182/genModel.o ../src/TinyEngine/codegen/Source/genModel.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.c  .generated_files/flags/default/12b0b66e8f918766fae328f42f4af6b8dd6b20e4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/3091270a6e089fbb6d2a56c28befa9f99fad4b85 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/318d9dcbb077a12627c70994278ad8e736adb3b8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride1_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.c  .generated_files/flags/default/7cd1faf8ae42d0a582fdbb3652f301c4e11452dd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/7e215919ec692c10664c0e3c1505dab86d311b52 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/e8d20d746df5a261f80bcc72d4888f6dc142c2ff .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel3x3_stride2_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.c  .generated_files/flags/default/632b60491d256a72f41a0999343a11bfaf8d9361 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/48abd30342b9404a0538a19f9107137e5c3eea77 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/122fa6d0c72f57f11c6fe27f6ce20d43f601ba1f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride1_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.c  .generated_files/flags/default/8a47b554445979fef27feee2e781a90fc31cb8c4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/20d0039ba0cd144c6932a0114a6acedc20854468 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/46f295c3caf3d81bf5ee7428a10ca69e027c1905 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel5x5_stride2_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.c  .generated_files/flags/default/dd2a2f9dcce1fb3d8cb591319a416c296994d2ef .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/682253c57f96966d71b2769f4ecc9a818016e356 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/384d416ccc3d9a98798fa7e46ec9caeb86c73a0d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride1_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.c  .generated_files/flags/default/50c2edb5ddd4058553b99ce53ed85ab2b08f4aa0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.c  .generated_files/flags/default/4a0a579df892f2a687c60160f6a44e38e11dbac7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_bitmask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o: ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.c  .generated_files/flags/default/5b059349e6da482042041e3b4cbf25519b0a511e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2044522182" 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/2044522182/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.o ../src/TinyEngine/codegen/Source/depthwise_kernel7x7_stride2_inplace_CHW_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/add_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/add_fpreq.c  .generated_files/flags/default/33969e26bbf717fbd5799556acb37c6e5b4d8cf9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/add_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/add_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/add_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/add_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/add_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch8_fpreq.c  .generated_files/flags/default/e08bf8bb109874bd03db432c3357062f21299f7c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch8_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch8_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch16_fpreq.c  .generated_files/flags/default/56fe187d204ae687a00b9405ba39687530e3c793 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch16_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch16_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch24_fpreq.c  .generated_files/flags/default/57b9d42a3b4feec3f2c68200008170ac809ade4e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch24_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch24_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch48_fpreq.c  .generated_files/flags/default/ccc9374073994b38d573efda7efc44c2ba98127 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_ch48_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_ch48_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq.c  .generated_files/flags/default/335223dd18655846821eeb6933820536443231b4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c  .generated_files/flags/default/437892adf8a3d68555349e63152cf72d06bafced .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_oddch_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask.c  .generated_files/flags/default/4efb2634c52e34f07e85ec836d07ebfd47990b57 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask_partialCH.c  .generated_files/flags/default/c8c5efd4d2caad6165c653ee982620bfbeef45f1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_1x1_s8_fpreq_mask_partialCH.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_fpreq_mask_partialCH.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.c  .generated_files/flags/default/b8710a41affb8fb8d81e7213f3d4c6aa5631320d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/convolve_s8_kernel3_inputch3_stride2_pad1_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o: ../src/TinyEngine/src/kernels/fp_requantize_op/mat_mul_kernels_fpreq.c  .generated_files/flags/default/f7fa07bde2e7d1fe40cf643fa12b7ca901bf1b0a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/564489790" 
	@${RM} ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o.d 
	@${RM} ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o.d" -o ${OBJECTDIR}/_ext/564489790/mat_mul_kernels_fpreq.o ../src/TinyEngine/src/kernels/fp_requantize_op/mat_mul_kernels_fpreq.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/add.o: ../src/TinyEngine/src/kernels/int_forward_op/add.c  .generated_files/flags/default/21741c6a2ffe06720e4abf2f200ebfefffc753b8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/add.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/add.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/add.o.d" -o ${OBJECTDIR}/_ext/1408189694/add.o ../src/TinyEngine/src/kernels/int_forward_op/add.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_convolve_s8_4col.c  .generated_files/flags/default/2ad45d2f989a9dc63705ace36a8fbc3ecb3e8be9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_convolve_s8_4col.o ../src/TinyEngine/src/kernels/int_forward_op/arm_convolve_s8_4col.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel3_input3_s8_s16.c  .generated_files/flags/default/f95016b29075e1ebc049b384bb51aa6aeee9d515 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel3_input3_s8_s16.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel3_input3_s8_s16.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16.c  .generated_files/flags/default/5092168ea352e0b6fdc95761be34c62c58fdeb09 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.c  .generated_files/flags/default/a2d7aa9dcf7f60619bff874ce6855417db6e432e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_8mul.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o: ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.c  .generated_files/flags/default/35efb8427781584b03a9940d2fd2994104e0c170 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o.d" -o ${OBJECTDIR}/_ext/1408189694/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.o ../src/TinyEngine/src/kernels/int_forward_op/arm_nn_mat_mult_kernel_s8_s16_reordered_oddch.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/avgpooling.o: ../src/TinyEngine/src/kernels/int_forward_op/avgpooling.c  .generated_files/flags/default/b3f0b0bcb5d9185bf34971ec399b118849a7b3e9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/avgpooling.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/avgpooling.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/avgpooling.o.d" -o ${OBJECTDIR}/_ext/1408189694/avgpooling.o ../src/TinyEngine/src/kernels/int_forward_op/avgpooling.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/concat_ch.o: ../src/TinyEngine/src/kernels/int_forward_op/concat_ch.c  .generated_files/flags/default/f2bc1fb0f7776ffb5f70ee2241f47f308c97693d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/concat_ch.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/concat_ch.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/concat_ch.o.d" -o ${OBJECTDIR}/_ext/1408189694/concat_ch.o ../src/TinyEngine/src/kernels/int_forward_op/concat_ch.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8.c  .generated_files/flags/default/23dfca5a8b3cc83d99c23a6a8f19b6a760f6b3c8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_SRAM.c  .generated_files/flags/default/b508b4b443bcf6a0b56f4febe140fe09c1638915 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_SRAM.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_SRAM.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch8.c  .generated_files/flags/default/f29be001aa724f256ed9e3b01fbac0e3c31b775f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch8.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch8.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch16.c  .generated_files/flags/default/422c500e1cdfc4a575f5bc6118b9caa4dcb73106 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch16.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch16.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch24.c  .generated_files/flags/default/6fa97f2aa7da31c2ab1a98b043d7afedf48d85cb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch24.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch24.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch48.c  .generated_files/flags/default/9da044c3b05a74f7f5a2c545182b2f12e789553 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_ch48.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_ch48.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_kbuf.c  .generated_files/flags/default/967830fb32daa14310298ceb2588b9e572bef57f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_kbuf.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_kbuf.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_oddch.c  .generated_files/flags/default/b4ea16c53e32031a8debe454c2ad9c9f2f26698f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_oddch.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_oddch.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_skip_pad.c  .generated_files/flags/default/1008678052ea54d2062691ce8b3c39e92405894b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_1x1_s8_skip_pad.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_1x1_s8_skip_pad.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel2x3_inputch3_stride2_pad1.c  .generated_files/flags/default/cf0d6271060a7ed2ad5349740890e03ee947dc99 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel2x3_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel2x3_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_inputch3_stride2_pad1.c  .generated_files/flags/default/6ffa08bfed9d443e61b2b550783dc24024ae54bd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_stride1_pad1.c  .generated_files/flags/default/5696c0a1a65601939b2f982a1ec631440cf58a80 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3_stride1_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3_stride1_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3x2_inputch3_stride2_pad1.c  .generated_files/flags/default/7238bd3b4900ab75d31d9cbaad0d54700f371780 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_s8_kernel3x2_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_s8_kernel3x2_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride1_pad1.c  .generated_files/flags/default/50f90a9ccfcf048654febf54d7356c7c5a6429a2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride1_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride1_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o: ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride2_pad1.c  .generated_files/flags/default/7df874a78081653406b71d2c02440bd26d5b32df .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o.d" -o ${OBJECTDIR}/_ext/1408189694/convolve_u8_kernel3_inputch3_stride2_pad1.o ../src/TinyEngine/src/kernels/int_forward_op/convolve_u8_kernel3_inputch3_stride2_pad1.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/element_mult.o: ../src/TinyEngine/src/kernels/int_forward_op/element_mult.c  .generated_files/flags/default/10d805bcb5cc8979fb0dafe739fdbabfad500e24 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/element_mult.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/element_mult.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/element_mult.o.d" -o ${OBJECTDIR}/_ext/1408189694/element_mult.o ../src/TinyEngine/src/kernels/int_forward_op/element_mult.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/fully_connected.o: ../src/TinyEngine/src/kernels/int_forward_op/fully_connected.c  .generated_files/flags/default/7b8a61a3e91bb4741bca3f789c3dcaed1330313f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/fully_connected.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/fully_connected.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/fully_connected.o.d" -o ${OBJECTDIR}/_ext/1408189694/fully_connected.o ../src/TinyEngine/src/kernels/int_forward_op/fully_connected.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o: ../src/TinyEngine/src/kernels/int_forward_op/mat_mul_fp.c  .generated_files/flags/default/dcfa993d28abd23539bbbc28cf71774710e6074b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o.d" -o ${OBJECTDIR}/_ext/1408189694/mat_mul_fp.o ../src/TinyEngine/src/kernels/int_forward_op/mat_mul_fp.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o: ../src/TinyEngine/src/kernels/int_forward_op/mat_mult_kernels.c  .generated_files/flags/default/b7a601e4052e17c0a78a2ef250f692ac4d88fd46 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o.d" -o ${OBJECTDIR}/_ext/1408189694/mat_mult_kernels.o ../src/TinyEngine/src/kernels/int_forward_op/mat_mult_kernels.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/maxpooling.o: ../src/TinyEngine/src/kernels/int_forward_op/maxpooling.c  .generated_files/flags/default/8a4b754a770955a5376cc2f3afde8cc34cf237c8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/maxpooling.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/maxpooling.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/maxpooling.o.d" -o ${OBJECTDIR}/_ext/1408189694/maxpooling.o ../src/TinyEngine/src/kernels/int_forward_op/maxpooling.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_convolve_s8_kernel3_inputch3_stride2.c  .generated_files/flags/default/977d2cb08ba0d05a35c88b8f2a694a59ea9a4118 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_convolve_s8_kernel3_inputch3_stride2.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_convolve_s8_kernel3_inputch3_stride2.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.c  .generated_files/flags/default/79cc6d6f773a06829b41393885718518a4937185 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride1_inplace_CHW.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.c  .generated_files/flags/default/f6fe7f339ae66402c24eeb1767ddebc0b25f7281 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_depthwise_kernel3x3_stride2_inplace_CHW.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o: ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.c  .generated_files/flags/default/e124bf7d8fc6d469ad529799313026eb1ee13725 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o.d" -o ${OBJECTDIR}/_ext/1408189694/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.o ../src/TinyEngine/src/kernels/int_forward_op/patchpadding_kbuf_convolve_s8_kernel3_inputch3_stride2.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/stable_softmax.o: ../src/TinyEngine/src/kernels/int_forward_op/stable_softmax.c  .generated_files/flags/default/42f65bc0ef8ccb6303e2020a5a2d0e0041207e67 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/stable_softmax.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/stable_softmax.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/stable_softmax.o.d" -o ${OBJECTDIR}/_ext/1408189694/stable_softmax.o ../src/TinyEngine/src/kernels/int_forward_op/stable_softmax.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1408189694/upsample_byte.o: ../src/TinyEngine/src/kernels/int_forward_op/upsample_byte.c  .generated_files/flags/default/35a941449f48c96ce346c59b2571dbe18c733223 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1408189694" 
	@${RM} ${OBJECTDIR}/_ext/1408189694/upsample_byte.o.d 
	@${RM} ${OBJECTDIR}/_ext/1408189694/upsample_byte.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1408189694/upsample_byte.o.d" -o ${OBJECTDIR}/_ext/1408189694/upsample_byte.o ../src/TinyEngine/src/kernels/int_forward_op/upsample_byte.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/main.o: ../src/main.c  .generated_files/flags/default/bb0d7268c31da2624d6be620f3262162d5579498 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/main.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/main.o.d" -o ${OBJECTDIR}/_ext/1360937237/main.o ../src/main.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/camera_capture.o: ../src/camera_capture.c  .generated_files/flags/default/efa8ac918f5f6f0131dfb9ab3553a486e3f65eed .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_capture.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_capture.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/camera_capture.o.d" -o ${OBJECTDIR}/_ext/1360937237/camera_capture.o ../src/camera_capture.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o: ../src/camera_hal_same54.c  .generated_files/flags/default/72779164f31dbf8cf696d0d8963dca826896bca3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o.d" -o ${OBJECTDIR}/_ext/1360937237/camera_hal_same54.o ../src/camera_hal_same54.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/ov7670.o: ../src/ov7670.c  .generated_files/flags/default/a3a7ca4e669b33ccef1376d7038f777d647386ce .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/ov7670.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/ov7670.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/ov7670.o.d" -o ${OBJECTDIR}/_ext/1360937237/ov7670.o ../src/ov7670.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
${OBJECTDIR}/_ext/1360937237/app.o: ../src/app.c  .generated_files/flags/default/b09afb1dd0a2c3deb40f967b3b73732b2b36e586 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app.o 
	${MP_CPPC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -ffunction-sections -fdata-sections -O1 -fno-common -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/app.o.d" -o ${OBJECTDIR}/_ext/1360937237/app.o ../src/app.c    -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compileCPP
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/_ext/1360937237/app_ml.o: ../src/app_ml.cpp  .generated_files/flags/default/1f3f5b64600d3498280eb73a612fd37f3473bed9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app_ml.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app_ml.o 
	${MP_CPPC} $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -x c++ -c -mprocessor=$(MP_PROCESSOR_OPTION)  -frtti -fexceptions -fno-check-new -fenforce-eh-specs -ffunction-sections -O1 -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/app_ml.o.d" -o ${OBJECTDIR}/_ext/1360937237/app_ml.o ../src/app_ml.cpp   -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
else
${OBJECTDIR}/_ext/1360937237/app_ml.o: ../src/app_ml.cpp  .generated_files/flags/default/5d78d02e227120320eaf431a30133c8868247478 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1360937237" 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app_ml.o.d 
	@${RM} ${OBJECTDIR}/_ext/1360937237/app_ml.o 
	${MP_CPPC} $(MP_EXTRA_CC_PRE)  -g -x c++ -c -mprocessor=$(MP_PROCESSOR_OPTION)  -frtti -fexceptions -fno-check-new -fenforce-eh-specs -ffunction-sections -O1 -I"../src" -I"../src/config/default" -I"../src/packs/ATSAME54P20A_DFP" -I"../src/packs/CMSIS/" -I"../src/packs/CMSIS/CMSIS/Core/Include" -I"../src/TinyEngine/include" -I"../src/TinyEngine/include/arm_cmsis" -I"../src/TinyEngine/codegen/Include" -I"../src/packs/CMSIS/CMSIS/NN/Include" -MP -MMD -MF "${OBJECTDIR}/_ext/1360937237/app_ml.o.d" -o ${OBJECTDIR}/_ext/1360937237/app_ml.o ../src/app_ml.cpp   -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}" ${PACK_COMMON_OPTIONS} 
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    ../src/config/default/ATSAME54P20A.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CPPC} $(MP_EXTRA_LD_PRE) -g   -mprocessor=$(MP_PROCESSOR_OPTION)  -mno-device-startup-code -o ${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D=__DEBUG_D,--defsym=_min_heap_size=512,--gc-sections,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	
else
${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   ../src/config/default/ATSAME54P20A.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CPPC} $(MP_EXTRA_LD_PRE)  -mprocessor=$(MP_PROCESSOR_OPTION)  -mno-device-startup-code -o ${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)  $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=_min_heap_size=512,--gc-sections,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	${MP_CC_DIR}\\xc32-bin2hex ${DISTDIR}/SAME54_OV7670.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} 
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
