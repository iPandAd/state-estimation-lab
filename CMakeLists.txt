cmake_minimum_required(VERSION 3.16)

project(state_estimation_lab
  VERSION 0.1.0
  DESCRIPTION "State estimation algorithms lab"
  LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Export compile_commands.json for clang-tidy / clangd
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

option(SEL_FETCH_DEPS "Auto-download missing dependencies via FetchContent" ON)

# ---------------------------------------------------------------------------
# Dependencies
#
# Resolution order:
#   1. find_package: found if installed system-wide (apt, brew, ...)
#      or provided by a Conan-generated toolchain (conan install + preset).
#   2. FetchContent fallback: pinned sources are downloaded automatically,
#      so a plain `cmake -B build` works with nothing installed.
#   3. If both fail and SEL_FETCH_DEPS=OFF, configuration aborts.
# ---------------------------------------------------------------------------
find_package(Eigen3 QUIET)
find_package(fmt QUIET)

if(NOT TARGET Eigen3::Eigen)
  if(NOT SEL_FETCH_DEPS)
    message(FATAL_ERROR "Eigen3 not found. Install it or set SEL_FETCH_DEPS=ON.")
  endif()
  message(STATUS "Eigen3 not found, fetching pinned sources (3.4.1)")
  # Eigen 3.4.x declares an old cmake_minimum_required; relax it for CMake >= 4.
  set(CMAKE_POLICY_VERSION_MINIMUM 3.5)
  include(FetchContent)
  FetchContent_Declare(eigen
    URL https://gitlab.com/libeigen/eigen/-/archive/3.4.1/eigen-3.4.1.tar.gz
    URL_HASH SHA256=b93c667d1b69265cdb4d9f30ec21f8facbbe8b307cf34c0b9942834c6d4fdbe2)
  set(EIGEN_BUILD_DOC OFF CACHE BOOL "" FORCE)
  set(EIGEN_BUILD_PKGCONFIG OFF CACHE BOOL "" FORCE)
  set(BUILD_TESTING OFF CACHE BOOL "" FORCE)
  FetchContent_MakeAvailable(eigen)
endif()

if(NOT TARGET fmt::fmt)
  if(NOT SEL_FETCH_DEPS)
    message(FATAL_ERROR "fmt not found. Install it or set SEL_FETCH_DEPS=ON.")
  endif()
  message(STATUS "fmt not found, fetching pinned sources (12.2.1)")
  include(FetchContent)
  FetchContent_Declare(fmt
    URL https://github.com/fmtlib/fmt/archive/refs/tags/12.2.1.tar.gz
    URL_HASH SHA256=449374d74f31b67796dece454d59b93e6f1538efcce0e9ac78000c98142c139e)
  set(FMT_TEST OFF CACHE BOOL "" FORCE)
  set(FMT_DOC OFF CACHE BOOL "" FORCE)
  set(FMT_INSTALL OFF CACHE BOOL "" FORCE)
  FetchContent_MakeAvailable(fmt)
endif()

# ---------------------------------------------------------------------------
# Project targets
# ---------------------------------------------------------------------------
add_executable(demo src/main.cpp)
target_link_libraries(demo PRIVATE Eigen3::Eigen fmt::fmt)
