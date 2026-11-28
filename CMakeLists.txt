cmake_minimum_required(VERSION 3.21)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

project(IconSaver)

# Ищем все .cpp файлы в папке src
file(GLOB_RECURSE SOURCES "src/*.cpp")

# Создаем библиотеку мода
add_library(${PROJECT_NAME} SHARED ${SOURCES})

# Подключаем официальный шаблон Geode для сборки
include(${CMAKE_CURRENT_SOURCE_DIR}/cmake/Geode.cmake)
