set(DEPENDENT_MP_BIN2HEXSAME54_OV7670_default_0u2WUa5c "c:/Program Files/Microchip/xc32/v5.10/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFSAME54_OV7670_default_0u2WUa5c ${CMAKE_CURRENT_LIST_DIR}/../../../../out/SAME54_OV7670/default.elf)
set(DEPENDENT_TARGET_DIRSAME54_OV7670_default_0u2WUa5c ${CMAKE_CURRENT_LIST_DIR}/../../../../out/SAME54_OV7670)
set(DEPENDENT_BYPRODUCTSSAME54_OV7670_default_0u2WUa5c ${DEPENDENT_TARGET_DIRSAME54_OV7670_default_0u2WUa5c}/${sourceFileNameSAME54_OV7670_default_0u2WUa5c}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIRSAME54_OV7670_default_0u2WUa5c}/${sourceFileNameSAME54_OV7670_default_0u2WUa5c}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXSAME54_OV7670_default_0u2WUa5c} --image ${DEPENDENT_DEPENDENT_TARGET_ELFSAME54_OV7670_default_0u2WUa5c} --image-generated-c ${sourceFileNameSAME54_OV7670_default_0u2WUa5c}.c --image-generated-h ${sourceFileNameSAME54_OV7670_default_0u2WUa5c}.h --image-copy-mode ${modeSAME54_OV7670_default_0u2WUa5c} --image-offset ${addressSAME54_OV7670_default_0u2WUa5c} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIRSAME54_OV7670_default_0u2WUa5c}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFSAME54_OV7670_default_0u2WUa5c})
add_custom_target(
    dependent_produced_source_artifactSAME54_OV7670_default_0u2WUa5c 
    DEPENDS ${DEPENDENT_TARGET_DIRSAME54_OV7670_default_0u2WUa5c}/${sourceFileNameSAME54_OV7670_default_0u2WUa5c}.c
    )
