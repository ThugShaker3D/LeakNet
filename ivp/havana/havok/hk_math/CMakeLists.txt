set(PROJECT_NAME hk_math)

################################################################################
# Source groups
################################################################################
set(no_group_source_files
    "dense_vector.h"
    "dense_vector.inl"
    "densematrix.cpp"
    "densematrix.h"
    "densematrix.inl"
    "densematrix_util.cpp"
    "densematrix_util.h"
    "densematrix_util.inl"
    "eulerangles.cpp"
    "eulerangles.h"
    "interval.h"
    "math.cpp"
    "math.h"
    "math.inl"
    "matrix3.cpp"
    "matrix3.h"
    "matrix3.inl"
    "odesolve.cpp"
    "odesolve.h"
    "plane.cpp"
    "plane.h"
    "plane.inl"
    "qtransform.h"
    "qtransform.inl"
    "ray.h"
    "ray.inl"
    "rotation.cpp"
    "rotation.h"
    "rotation.inl"
    "spatial_matrix.cpp"
    "spatial_matrix.h"
    "spatial_matrix.inl"
    "spatial_vector.cpp"
    "spatial_vector.h"
    "spatial_vector.inl"
    "transform.cpp"
    "transform.h"
    "transform.inl"
    "types.h"
    "vecmath.h"
    "vector4.h"
    "vector4.inl"
)
source_group("" FILES ${no_group_source_files})

set(gauss_elimination
    "gauss_elimination/gauss_elimination.cpp"
    "gauss_elimination/gauss_elimination.h"
)
source_group("gauss_elimination" FILES ${gauss_elimination})

set(incr_lu
    "incr_lu/incr_lu.cpp"
    "incr_lu/incr_lu.h"
)
source_group("incr_lu" FILES ${incr_lu})

set(lcp
    "lcp/lcp_solver.cpp"
    "lcp/lcp_solver.h"
)
source_group("lcp" FILES ${lcp})

set(matrix
    "matrix/matrix_inverter.h"
)
source_group("matrix" FILES ${matrix})

set(quaternion
    "quaternion/quaternion.cpp"
    "quaternion/quaternion.h"
    "quaternion/quaternion.inl"
    "quaternion/quaternion_util.cpp"
    "quaternion/quaternion_util.h"
)
source_group("quaternion" FILES ${quaternion})

set(vector3
    "vector3/vector3.cpp"
    "vector3/vector3.h"
    "vector3/vector3.inl"
    "vector3/vector3_util.cpp"
    "vector3/vector3_util.h"
    "vector3/vector3_util.inl"
)
source_group("vector3" FILES ${vector3})

set(vector_fpu
    "vector_fpu/vector_fpu.h"
    "vector_fpu/vector_fpu.inl"
)
source_group("vector_fpu" FILES ${vector_fpu})

set(ALL_FILES
    ${no_group_source_files}
    ${gauss_elimination}
    ${incr_lu}
    ${lcp}
    ${matrix}
    ${quaternion}
    ${vector3}
    ${vector_fpu}
)

################################################################################
# Target
################################################################################
add_library(${PROJECT_NAME} STATIC ${ALL_FILES})
set_target_properties(${PROJECT_NAME} PROPERTIES FOLDER "Main Projects/Common/Physics")

target_precompile_headers(${PROJECT_NAME} PRIVATE
    "$<$<COMPILE_LANGUAGE:CXX>:${CMAKE_CURRENT_SOURCE_DIR}/hk_math/vecmath.h>"
)

use_props(${PROJECT_NAME} "${CMAKE_CONFIGURATION_TYPES}" "${DEFAULT_CXX_PROPS}")
################################################################################
# Target name
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "hk_math"
        TARGET_NAME_RELEASE  "hk_math"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        TARGET_NAME_DEBUG    "hk_math"
        TARGET_NAME_RELEASE  "hk_math"
    )
endif()
################################################################################
# Output directory
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/../../hk_library/win32/debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/../../hk_library/win32/release"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    set_target_properties(${PROJECT_NAME} PROPERTIES
        OUTPUT_DIRECTORY_DEBUG    "${CMAKE_CURRENT_SOURCE_DIR}/../../hk_library/win32/debug"
        OUTPUT_DIRECTORY_RELEASE  "${CMAKE_CURRENT_SOURCE_DIR}/../../hk_library/win32/release"
    )
endif()
################################################################################
# MSVC runtime library
################################################################################
get_property(MSVC_RUNTIME_LIBRARY_DEFAULT TARGET ${PROJECT_NAME} PROPERTY MSVC_RUNTIME_LIBRARY)
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    string(CONCAT "MSVC_RUNTIME_LIBRARY_STR"
        $<$<CONFIG:Debug>:
            MultiThreadedDebug
        >
        $<$<CONFIG:Release>:
            MultiThreaded
        >
        $<$<NOT:$<OR:$<CONFIG:Debug>,$<CONFIG:Release>>>:${MSVC_RUNTIME_LIBRARY_DEFAULT}>
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    string(CONCAT "MSVC_RUNTIME_LIBRARY_STR"
        $<$<CONFIG:Debug>:
            MultiThreadedDebug
        >
        $<$<CONFIG:Release>:
            MultiThreaded
        >
        $<$<NOT:$<OR:$<CONFIG:Debug>,$<CONFIG:Release>>>:${MSVC_RUNTIME_LIBRARY_DEFAULT}>
    )
endif()
set_target_properties(${PROJECT_NAME} PROPERTIES MSVC_RUNTIME_LIBRARY ${MSVC_RUNTIME_LIBRARY_STR})

################################################################################
# Include directories
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.."
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.."
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_include_directories(${PROJECT_NAME} PUBLIC
        "$<$<CONFIG:Debug>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.."
        ">"
        "$<$<CONFIG:Release>:"
            "${CMAKE_CURRENT_SOURCE_DIR}/.."
        ">"
    )
endif()

################################################################################
# Compile definitions
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_WINDOWS;"
            "WIN32;"
            "_DEBUG;"
            "DEBUG;"
            "HK_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS"
        ">"
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        "$<$<CONFIG:Debug>:"
            "_WINDOWS;"
            "WIN32;"
            "_DEBUG;"
            "DEBUG;"
            "HK_DEBUG"
        ">"
        "$<$<CONFIG:Release>:"
            "WIN32;"
            "NDEBUG;"
            "_WINDOWS"
        ">"
    )
endif()

################################################################################
# Compile and link options
################################################################################
if(MSVC)
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /RTC1;
                /W3;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Oy-;
                /Gy;
                /W3;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_compile_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /Gm;
                /Od;
                /RTC1;
                /W3;
                /ZI
            >
            $<$<CONFIG:Release>:
                /O2;
                /GF;
                /Oy-;
                /Gy;
                /W3;
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            $<$<CONFIG:Template>:
                ${DEFAULT_CXX_DEBUG_INFORMATION_FORMAT}
            >
            ${DEFAULT_CXX_EXCEPTION_HANDLING}
        )
    endif()
    if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO
            >
            $<$<CONFIG:Release>:
                /NOLOGO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL
            >
        )
    elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
        target_link_options(${PROJECT_NAME} PRIVATE
            $<$<CONFIG:Debug>:
                /NOLOGO
            >
            $<$<CONFIG:Release>:
                /NOLOGO
            >
            $<$<CONFIG:Template>:
                /DEBUG:FULL
            >
        )
    endif()
endif()

################################################################################
# Custom build events
################################################################################
if("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x64")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\..\\lib\\common\\hk_math.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\..\\lib\\common\\hk_math.lib attrib -r ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\lib\\common\\hk_math.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\..\\lib\\common\\hk_math.lib attrib -r ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\lib\\common\\hk_math.pdb
    )
elseif("${CMAKE_VS_PLATFORM_NAME}" STREQUAL "x86")
    add_custom_command_if(
        OUTPUT "..\\..\\..\\..\\lib\\common\\hk_math.lib;%(Outputs)"
        COMMANDS
        COMMAND    $<CONFIG:Debug> if exist ..\\..\\..\\..\\lib\\common\\hk_math.lib attrib -r ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND    $<CONFIG:Debug> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND    $<CONFIG:Debug> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\lib\\common\\hk_math.pdb
        COMMAND  $<CONFIG:Release> if exist ..\\..\\..\\..\\lib\\common\\hk_math.lib attrib -r ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND  $<CONFIG:Release> copy "$<SHELL_PATH:$<TARGET_FILE:${PROJECT_NAME}>>" ..\\..\\..\\..\\lib\\common\\hk_math.lib
        COMMAND  $<CONFIG:Release> if exist "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" copy "${OUTPUT_DIRECTORY}${TARGET_NAME}.pdb" ..\\..\\..\\..\\lib\\common\\hk_math.pdb
    )
endif()

