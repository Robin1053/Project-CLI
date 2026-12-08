cmake_minimum_required(VERSION 3.24)

# Ohne Angabe wird für die GPU im aktuellen Rechner gebaut
if(NOT DEFINED CMAKE_CUDA_ARCHITECTURES)
  set(CMAKE_CUDA_ARCHITECTURES native)
endif()

project({{projectName}} LANGUAGES CXX CUDA)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CUDA_STANDARD 17)

add_executable({{projectName}} src/main.cu)
