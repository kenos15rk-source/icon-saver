cmake_minimum_required(VERSION 3.21)
project(IconSaver)

file(GLOB SOURCES "src/*.cpp")
add_library(${PROJECT_NAME} SHARED ${SOURCES})

# Официальный экшен сам подставит правильный путь к Geode.cmake
include(${GEODE_SDK}/cmake/Geode.cmake)
