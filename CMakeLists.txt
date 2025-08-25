cmake_minimum_required(VERSION 3.18)  # CUDA language support is better with 3.18+
project(gpuProject LANGUAGES CXX CUDA)

# Set C++ and CUDA standards
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Set CUDA standard
set(CMAKE_CUDA_STANDARD 14)
set(CMAKE_CUDA_STANDARD_REQUIRED ON)

# Define the main source directories
set(SRC_DIR ${CMAKE_SOURCE_DIR}/src)
set(KERNAL_DIR ${CMAKE_SOURCE_DIR}/kernal)
set(INCLUDE_DIR ${CMAKE_SOURCE_DIR}/include)

# Collect all .cpp files from src/
file(GLOB_RECURSE CPP_SOURCES ${SRC_DIR}/*.cpp)

# Collect all .cu files from kernal/
file(GLOB_RECURSE CUDA_SOURCES ${KERNAL_DIR}/*.cu)

# Add the executable
add_executable(${PROJECT_NAME}
    ${CPP_SOURCES}
    ${CUDA_SOURCES}
)

# Include the headers
target_include_directories(${PROJECT_NAME}
    PRIVATE
        ${INCLUDE_DIR}
)

# Optional: Set CUDA properties (e.g., separable compilation)
set_target_properties(${PROJECT_NAME} PROPERTIES
    CUDA_SEPARABLE_COMPILATION ON
)
