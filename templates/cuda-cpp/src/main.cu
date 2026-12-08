#include <cstdio>

#include <cuda_runtime.h>

__global__ void hello() {
  printf("Hallo von Thread %d\n", threadIdx.x);
}

int main() {
  hello<<<1, 4>>>();

  cudaError_t err = cudaDeviceSynchronize();
  if (err != cudaSuccess) {
    std::fprintf(stderr, "CUDA-Fehler: %s\n", cudaGetErrorString(err));
    return 1;
  }
  return 0;
}
