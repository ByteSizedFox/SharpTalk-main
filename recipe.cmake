function(_sharpvoxtts_ref RESULT_VAR)
  cl_get_var("SharpVoxTTS_REF" REF ENV)
  if("${REF}" STREQUAL "")
    set(REF "main")
  endif()
  set(${RESULT_VAR} "${REF}" PARENT_SCOPE)
endfunction()

function(_sharpvoxtts_short_ref REF RESULT_VAR)
  if(REF MATCHES "^[0-9a-f]+$" AND NOT REF MATCHES "^.?.?.?.?.?.?.?$")
    string(SUBSTRING "${REF}" 0 7 REF)
  endif()
  set(${RESULT_VAR} "${REF}" PARENT_SCOPE)
endfunction()

function(_recipe_SharpVoxTTS_system)
  if(CL_REQUIRE_SHARED)
    return()
  endif()

  find_package(sharpvox CONFIG QUIET)

  if(TARGET sharpvox::sharpvox AND NOT TARGET SharpVoxTTS)
    set_target_properties(sharpvox::sharpvox PROPERTIES IMPORTED_GLOBAL TRUE)
    add_library(SharpVoxTTS ALIAS sharpvox::sharpvox)
  endif()
endfunction()

function(_recipe_SharpVoxTTS_source)
  if(CL_REQUIRE_SHARED)
    message(FATAL_ERROR "[Catalog] SharpVoxTTS: only builds as a static library, SHARED was requested")
  endif()

  _sharpvoxtts_ref(REF)
  _sharpvoxtts_short_ref("${REF}" SHORT_REF)
  cl_set_version("${SHORT_REF}")

  cl_get_var("SharpVoxTTS_MECAB" WITH_MECAB ENV)
  if(WITH_MECAB)
    set(MECAB_VALUE "ON")
  else()
    set(MECAB_VALUE "OFF")
  endif()

  if(NOT DEFINED CMAKE_CXX_STANDARD)
    set(CMAKE_CXX_STANDARD 11)
  endif()

  cl_import_source(
    NAME SharpVoxTTS
    URL https://github.com/dectalk/SharpVoxTTS/archive/${REF}.tar.gz
    OPTIONS "HAVE_MECAB" "${MECAB_VALUE}"
  )

  if(TARGET sharpvox AND NOT TARGET SharpVoxTTS)
    add_library(SharpVoxTTS ALIAS sharpvox)
  endif()
endfunction()

function(_recipe_SharpVoxTTS_latest)
  _sharpvoxtts_ref(REF)
  _sharpvoxtts_short_ref("${REF}" SHORT_REF)
  cl_set_version("${SHORT_REF}")
endfunction()
