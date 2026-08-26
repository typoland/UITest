# Adjust ../../SwiftDrivers depth to match where this project lives.
include("${CMAKE_CURRENT_LIST_DIR}/../../SwiftDrivers/EmbeddedSwift.cmake")

# No driver list here: the project's top-level CMakeLists.txt named them and
# Prepare.cmake resolved them, early enough for the component manager.
swift_embedded_main()
