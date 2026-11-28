cmake_minimum_required(VERSION 3.25)
project(IconSaver VERSION 1.0.0)

add_library(${PROJECT_NAME} SHARED src/main.cpp)
target_compile_features(${PROJECT_NAME} PUBLIC cxx_std_23)

# Подключаем официальный скрипт Geode
include($ENV{GEODE_SDK}/cmake/Geode.cmake)

# Вызываем функцию настройки мода
setup_geode_mod(${PROJECT_NAME})
