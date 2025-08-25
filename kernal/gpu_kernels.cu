#include <cuda_runtime.h>
#include <stdio.h>
#include "gpu_project/cuda_utils.hpp"


__global__ void helloGPU() {
    printf("Hello from GPU thread %d\n", threadIdx.x);
}

void run_gpu_kernel() {
    helloGPU<<<1, 5>>>();
    cudaDeviceSynchronize();
    printf("GPU kernel executed successfully\n");
}
