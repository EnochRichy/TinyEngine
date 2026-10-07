include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(ML_OV7670_GFX_default_library_list )

# Handle files with suffix s, for group default-XC32
if(ML_OV7670_GFX_default_default_XC32_FILE_TYPE_assemble)
add_library(ML_OV7670_GFX_default_default_XC32_assemble OBJECT ${ML_OV7670_GFX_default_default_XC32_FILE_TYPE_assemble})
    ML_OV7670_GFX_default_default_XC32_assemble_rule(ML_OV7670_GFX_default_default_XC32_assemble)
    list(APPEND ML_OV7670_GFX_default_library_list "$<TARGET_OBJECTS:ML_OV7670_GFX_default_default_XC32_assemble>")

endif()

# Handle files with suffix S, for group default-XC32
if(ML_OV7670_GFX_default_default_XC32_FILE_TYPE_assembleWithPreprocess)
add_library(ML_OV7670_GFX_default_default_XC32_assembleWithPreprocess OBJECT ${ML_OV7670_GFX_default_default_XC32_FILE_TYPE_assembleWithPreprocess})
    ML_OV7670_GFX_default_default_XC32_assembleWithPreprocess_rule(ML_OV7670_GFX_default_default_XC32_assembleWithPreprocess)
    list(APPEND ML_OV7670_GFX_default_library_list "$<TARGET_OBJECTS:ML_OV7670_GFX_default_default_XC32_assembleWithPreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(ML_OV7670_GFX_default_default_XC32_FILE_TYPE_compile)
add_library(ML_OV7670_GFX_default_default_XC32_compile OBJECT ${ML_OV7670_GFX_default_default_XC32_FILE_TYPE_compile})
    ML_OV7670_GFX_default_default_XC32_compile_rule(ML_OV7670_GFX_default_default_XC32_compile)
    list(APPEND ML_OV7670_GFX_default_library_list "$<TARGET_OBJECTS:ML_OV7670_GFX_default_default_XC32_compile>")

endif()

# Handle files with suffix cpp, for group default-XC32
if(ML_OV7670_GFX_default_default_XC32_FILE_TYPE_compile_cpp)
add_library(ML_OV7670_GFX_default_default_XC32_compile_cpp OBJECT ${ML_OV7670_GFX_default_default_XC32_FILE_TYPE_compile_cpp})
    ML_OV7670_GFX_default_default_XC32_compile_cpp_rule(ML_OV7670_GFX_default_default_XC32_compile_cpp)
    list(APPEND ML_OV7670_GFX_default_library_list "$<TARGET_OBJECTS:ML_OV7670_GFX_default_default_XC32_compile_cpp>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(ML_OV7670_GFX_default_default_XC32_FILE_TYPE_dependentObject)
add_library(ML_OV7670_GFX_default_default_XC32_dependentObject OBJECT ${ML_OV7670_GFX_default_default_XC32_FILE_TYPE_dependentObject})
    ML_OV7670_GFX_default_default_XC32_dependentObject_rule(ML_OV7670_GFX_default_default_XC32_dependentObject)
    list(APPEND ML_OV7670_GFX_default_library_list "$<TARGET_OBJECTS:ML_OV7670_GFX_default_default_XC32_dependentObject>")

endif()


# Main target for this project
add_executable(ML_OV7670_GFX_default_image_DJ4_xTvD ${ML_OV7670_GFX_default_library_list})

set_target_properties(ML_OV7670_GFX_default_image_DJ4_xTvD PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    RUNTIME_OUTPUT_DIRECTORY "${ML_OV7670_GFX_default_output_dir}")
target_link_libraries(ML_OV7670_GFX_default_image_DJ4_xTvD PRIVATE ${ML_OV7670_GFX_default_default_XC32_FILE_TYPE_link})
# Add the link options from the rule file.
ML_OV7670_GFX_default_link_rule( ML_OV7670_GFX_default_image_DJ4_xTvD)

# Add bin2hex target for converting built file to a .hex file.
string(REGEX REPLACE [.]elf$ .hex ML_OV7670_GFX_default_image_name_hex ${ML_OV7670_GFX_default_image_name})
add_custom_target(ML_OV7670_GFX_default_Bin2Hex ALL
    COMMAND ${MP_BIN2HEX} \"${ML_OV7670_GFX_default_output_dir}/${ML_OV7670_GFX_default_image_name}\"
    BYPRODUCTS ${ML_OV7670_GFX_default_output_dir}/${ML_OV7670_GFX_default_image_name_hex}
    COMMENT "Convert built file to .hex")
add_dependencies(ML_OV7670_GFX_default_Bin2Hex ML_OV7670_GFX_default_image_DJ4_xTvD)



add_custom_target(
    merge_loadable_files ALL
    COMMAND hexmate  d:/TinyEngine/tinysrc/TinyEngine/third_party/CMSIS/CMSIS/DAP/Firmware/Examples/LPC-Link2/V1/Objects/CMSIS_DAP.hex d:/TinyEngine/tinysrc/TinyEngine/third_party/CMSIS/CMSIS/DAP/Firmware/Examples/LPC-Link2/V2/Objects/CMSIS_DAP.hex d:/TinyEngine/tinysrc/TinyEngine/third_party/CMSIS/CMSIS/DAP/Firmware/Examples/MCU-LINK/Objects/CMSIS_DAP.hex ${CMAKE_CURRENT_SOURCE_DIR}/../../../out/ML_OV7670_GFX/default.hex  -O${CMAKE_CURRENT_SOURCE_DIR}/../../../out/ML_OV7670_GFX/default-unified.hex
    BYPRODUCTS ${CMAKE_CURRENT_SOURCE_DIR}/../../../out/ML_OV7670_GFX/default-unified.hex
    COMMENT "Merging loadable hex files into unified image")
add_dependencies(merge_loadable_files ML_OV7670_GFX_default_Bin2Hex)

