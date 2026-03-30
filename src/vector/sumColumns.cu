#include "../../include/vector.h"

__global__ void vector::sumColumns(const int * matrix, int * row_sum, unsigned int dimension){
  unsigned int global_thread_index = threadIdx.x + blockIdx.x * blockDim.x;

  if (global_thread_index >= dimension)
    return;

  int sum = 0;
  for (int i = 0; i < dimension; ++i )
    sum += matrix[global_thread_index + i * dimension];
  row_sum[global_thread_index] = sum;
}
