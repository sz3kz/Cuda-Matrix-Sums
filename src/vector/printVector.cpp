#include "../../include/vector.h"

void vector::printVector(const char * prompt, const int * vector, unsigned int dimension, unsigned int width){
  if (dimension == 0) 
    return;
  printf("%s:\n[%*d", prompt, width, vector[0]);
  for (unsigned int i = 1; i < dimension; ++i)
    printf(",%*d ", width, vector[i]);
  printf("]\n");
}
