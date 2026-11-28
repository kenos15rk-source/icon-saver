cmake_minimum_required(VERSION 3.25)
project(IconSaver VERSION 1.0.0)

add_library(${PROJECT_NAME} SHARED src/main.cpp)
target_compile_features(${PROJECT_NAME} PUBLIC cxx_std_23)

# Принудительно подключаем SDK как подпроект, чтобы найти функцию setup_geode_mod
if (NOT DEFINED ENV{GEODE_SDK})
    message(FATAL_ERROR "GEODE_SDK environment variable is not set!")
endif()

add_subdirectory($ENV{GEODE_SDK} ${CMAKE_CURRENT_BINARY_DIR}/geode)

# Теперь функция точно доступна
setup_geode_mod(${PROJECT_NAME})
