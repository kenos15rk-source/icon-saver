cmake_minimum_required(VERSION 3.21)
project(IconSaver)

add_library(${PROJECT_NAME} SHARED src/main.cpp)
target_compile_features(${PROJECT_NAME} PUBLIC cxx_std_20)

# Официальный экшен всегда скачивает SDK в эту папку на сервере GitHub
set(GEODE_SDK_PATH "$ENV{GITHUB_WORKSPACE}/geode-sdk" CACHE PATH "Geode SDK path")

# Если по этому пути файла нет, пробуем стандартный
if(NOT EXISTS "${GEODE_SDK_PATH}/cmake/Geode.cmake")
    set(GEODE_SDK_PATH "$ENV{GEODE_SDK}")
endif()

include(${GEODE_SDK_PATH}/cmake/Geode.cmake)
setup_geode_mod(${PROJECT_NAME})
