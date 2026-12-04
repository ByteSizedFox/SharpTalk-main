# Packs SHARPVOX_ASSETS, all of data/assets/ unless set, and sets SHARPVOX_ASSETS_SOURCE to the file that links it.
get_filename_component(SHARPVOX_ASSETS_ROOT "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)
if(NOT SHARPVOX_ASSETS)
	file(GLOB SHARPVOX_ASSETS RELATIVE "${SHARPVOX_ASSETS_ROOT}/data/assets" "${SHARPVOX_ASSETS_ROOT}/data/assets/*")
endif()

set(SHARPVOX_ASSETS_SOURCE "${SHARPVOX_ASSETS_ROOT}/data/assets.S")
set(SHARPVOX_ASSETS_TAR "${CMAKE_CURRENT_BINARY_DIR}/sharpvox_assets.tar")

# ESP-IDF evaluates components once in script mode, without a build directory
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
	enable_language(ASM)
	find_package(Python3 REQUIRED COMPONENTS Interpreter)
	set(paths ${SHARPVOX_ASSETS})
	list(TRANSFORM paths PREPEND "${SHARPVOX_ASSETS_ROOT}/data/assets/")
	add_custom_command(
		OUTPUT "${SHARPVOX_ASSETS_TAR}"
		COMMAND ${Python3_EXECUTABLE} "${SHARPVOX_ASSETS_ROOT}/data/pack.py" "${SHARPVOX_ASSETS_TAR}" ${paths}
		DEPENDS ${paths} "${SHARPVOX_ASSETS_ROOT}/data/pack.py"
		VERBATIM)
	set_source_files_properties("${SHARPVOX_ASSETS_SOURCE}" PROPERTIES
		COMPILE_OPTIONS "-DSHARPVOX_ASSETS_PATH=\"${SHARPVOX_ASSETS_TAR}\""
		OBJECT_DEPENDS "${SHARPVOX_ASSETS_TAR}")
endif()
