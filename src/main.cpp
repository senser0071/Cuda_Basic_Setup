#include <iostream>
#include "gpu_project/cuda_utils.hpp"

int main() {
    std::cout << "Running CPU code" << std::endl;
    run_gpu_kernel();
    std::cout << "GPU execution completed" << std::endl;
    return 0;
}
