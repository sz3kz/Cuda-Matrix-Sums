#include "../include/main.h"
#include "../include/vector.h"
#include "../include/interractive.h"
#include "../include/timer.h"

int main(){
  srand( static_cast<unsigned int> (time(NULL)) );
  int * host_matrix;
  int * host_row_sum;
  int * host_column_sum;

  host_matrix = vector::initialize(VECTOR_DIMENSION*VECTOR_DIMENSION, RAND_UPPER_LIMIT);
  host_row_sum = new int[VECTOR_DIMENSION]();
  host_column_sum = new int[VECTOR_DIMENSION]();

  puts("\t\tHUMAN SYNTAX");
  vector::printMatrix("Vector A", host_matrix, VECTOR_DIMENSION, interractive::calculateWidth(RAND_UPPER_LIMIT));

  int * device_matrix;
  int * device_row_sum;
  int * device_column_sum;

  cudaMalloc(&device_matrix, sizeof(int) * VECTOR_DIMENSION*VECTOR_DIMENSION);
  cudaMalloc(&device_row_sum, sizeof(int) * VECTOR_DIMENSION);
  cudaMalloc(&device_column_sum, sizeof(int) * VECTOR_DIMENSION);

  cudaMemcpy(device_matrix, host_matrix, sizeof(int) * VECTOR_DIMENSION*VECTOR_DIMENSION, cudaMemcpyHostToDevice);
  cudaMemcpy(device_row_sum, host_row_sum, sizeof(int) * VECTOR_DIMENSION, cudaMemcpyHostToDevice);
  cudaMemcpy(device_column_sum, host_column_sum, sizeof(int) * VECTOR_DIMENSION, cudaMemcpyHostToDevice);

  vector::sumRows<<<vector::calculateBlockAmount(VECTOR_DIMENSION, THREADS_PER_BLOCK),THREADS_PER_BLOCK>>>(device_matrix, device_row_sum, VECTOR_DIMENSION);
  vector::sumColumns<<<vector::calculateBlockAmount(VECTOR_DIMENSION, THREADS_PER_BLOCK),THREADS_PER_BLOCK>>>(device_matrix, device_column_sum, VECTOR_DIMENSION);

  cudaMemcpy(host_row_sum, device_row_sum, sizeof(int) * VECTOR_DIMENSION, cudaMemcpyDeviceToHost);
  cudaMemcpy(host_column_sum, device_column_sum, sizeof(int) * VECTOR_DIMENSION, cudaMemcpyDeviceToHost);

  puts("\t\tRESULT");
  vector::printVector("Row sums", host_row_sum, VECTOR_DIMENSION, interractive::calculateWidth(RAND_UPPER_LIMIT));
  vector::printVector("Column sums", host_column_sum, VECTOR_DIMENSION, interractive::calculateWidth(RAND_UPPER_LIMIT));


  delete[] host_matrix;

  cudaFree(device_matrix);
  return 0;
}

