#include "../include/main.h"
#include "../include/vector.h"
#include "../include/interractive.h"
#include "../include/timer.h"

int main(){
  srand( static_cast<unsigned int> (time(NULL)) );
  int * host_matrix;
  int * host_row_sum;

  host_matrix = vector::initialize(VECTOR_DIMENSION*VECTOR_DIMENSION, RAND_UPPER_LIMIT);
  host_row_sum = new int[VECTOR_DIMENSION]();

  puts("\t\tHUMAN SYNTAX");
  vector::printMatrix("Vector A", host_matrix, VECTOR_DIMENSION, interractive::calculateWidth(RAND_UPPER_LIMIT));
  vector::printVector("Row sums", host_row_sum, VECTOR_DIMENSION, interractive::calculateWidth(RAND_UPPER_LIMIT));

  int * device_matrix;

  cudaMalloc(&device_matrix, sizeof(int) * VECTOR_DIMENSION*VECTOR_DIMENSION);

  cudaMemcpy(device_matrix, host_matrix, sizeof(int) * VECTOR_DIMENSION*VECTOR_DIMENSION, cudaMemcpyHostToDevice);

  puts("\t\tRESULT");
  vector::printVector("Row sums:", host_row_sum, VECTOR_DIMENSION, interractive::calculateWidth(RAND_UPPER_LIMIT));

  delete[] host_matrix;

  cudaFree(device_matrix);
  return 0;
}

