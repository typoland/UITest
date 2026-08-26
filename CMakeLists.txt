cmake_minimum_required(VERSION 3.29)

# ===========================================================================
#  The drivers this project uses. Folder names under SwiftDrivers/Sources;
#  dependencies resolve on their own (DRIVERS Theremin also builds MIDI,
#  QMI8658, I2C), and Core is always included.
#
#  It lives HERE rather than in main/CMakeLists.txt because registry
#  components are downloaded before any component CMakeLists is evaluated --
#  see the note at the top of SwiftDrivers/Prepare.cmake.
# ===========================================================================
set(SWIFT_DRIVERS UILVGL)

include($ENV{IDF_PATH}/tools/cmake/project.cmake)
idf_build_set_property(MINIMAL_BUILD ON)

# Adjust ../SwiftDrivers depth to match where this project lives.
include("${CMAKE_CURRENT_LIST_DIR}/../SwiftDrivers/Prepare.cmake")

project(uitest)
