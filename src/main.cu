#include "../include/main.h"
#include "../include/vector.h"
#include "../include/interractive.h"
#include "../include/timer.h"

int main(){
  srand( static_cast<unsigned int> (time(NULL)) );
  int * host_matrix;

  host_matrix = vector::initialize(VECTOR_DIMENSION*VECTOR_DIMENSION, RAND_UPPER_LIMIT);
  puts("\t\tHUMAN SYNTAX");
  vector::print("Vector A", host_matrix, VECTOR_DIMENSION, interractive::calculateWidth(RAND_UPPER_LIMIT));

  int * device_matrix;

  cudaMalloc(&device_matrix, sizeof(int) * VECTOR_DIMENSION*VECTOR_DIMENSION);

  cudaMemcpy(device_matrix, host_matrix, sizeof(int) * VECTOR_DIMENSION*VECTOR_DIMENSION, cudaMemcpyHostToDevice);

  puts("\t\tRESULT");

  delete[] host_matrix;

  cudaFree(device_matrix);
  return 0;
}

