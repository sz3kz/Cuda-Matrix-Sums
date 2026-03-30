#ifndef MY_VECTOR_H
#define MY_VECTOR_H

#include <iostream>
#include <cstdlib>
#include <ctime>

namespace vector{
  int * initialize(unsigned int length, unsigned int upper_limit );
  void printMatrix(const char * prompt, const int * vector, unsigned int dimension, unsigned int width);
  unsigned int calculateBlockAmount(unsigned int dimension, unsigned int threads_per_block);
  void printVector(const char * prompt, const int * vector, unsigned int dimension, unsigned int width);
  void printWolfram(const char * prompt, const int * vector, unsigned int dimension);
  #ifdef __CUDACC__
  __global__ void sumRows(const int * matrix, int * row_sum, unsigned int dimension);
  __global__ void sumColumns(const int * matrix, int * row_sum, unsigned int dimension);
  #endif
}

#endif
