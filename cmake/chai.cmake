set(CHAISCRIPT_VERSION 6.1.0)
find_package(chaiscript ${CHAISCRIPT_VERSION} QUIET)

if (NOT chaiscript_FOUND)
  include(FetchContent)

  FetchContent_Declare(
    chaiscript
    GIT_REPOSITORY https://github.com/ChaiScript/ChaiScript.git
    # develop at Jul 30, 2025; v6.1.0 does not compile with VS 2026
    GIT_TAG 2eb3279c391854c7a005b82ad121802e88b7c171
  )

  FetchContent_GetProperties(chaiscript)
  if (NOT chaiscript_POPULATED)
    set(FETCHCONTENT_QUIET NO)
    FetchContent_Populate(chaiscript)

    set(BUILD_SAMPLES OFF CACHE BOOL "" FORCE)
    set(BUILD_MODULES ON CACHE BOOL "" FORCE)
    set(BUILD_TESTING OFF CACHE BOOL "" FORCE)
    set(BUILD_LIBFUZZ_TESTER OFF CACHE BOOL "" FORCE)
    set(BUILD_IN_CPP17_MODE ON CACHE BOOL "" FORCE)
  endif()

  add_library(chaiscript INTERFACE IMPORTED GLOBAL)
  target_include_directories(chaiscript INTERFACE "${chaiscript_SOURCE_DIR}/include")
endif()

message(STATUS "chaiscript_SOURCE_DIR ${chaiscript_SOURCE_DIR}")

get_target_property(includes chaiscript INTERFACE_INCLUDE_DIRECTORIES)
message(STATUS "chaiscript ${includes}")
