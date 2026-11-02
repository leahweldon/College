//
// CSU33014 Lab 1
//

// Please examine version each of the following routines with names
// starting lab1. Where the routine can be vectorized, please
// complete the corresponding vectorized routine using SSE vector
// intrinsics.

// Note the restrict qualifier in C indicates that "only the pointer
// itself or a value directly derived from it (such as pointer + 1)
// will be used to access the object to which it points".


#include <immintrin.h>
#include <stdio.h>

#include "lab1-code.h"

/****************  routine 0 *******************/

// Here is an example routine that should be vectorized
void lab1_routine0(float * restrict a, float * restrict b,
		    float * restrict c) {
  for (int i = 0; i < 1024; i++ ) {
    a[i] = b[i] * c[i];
  }
}

// here is a vectorized solution for the example above
void lab1_vectorized0(float * restrict a, float * restrict b,
		    float * restrict c) {
  __m128 a4, b4, c4;
  
  for (int i = 0; i < 1024; i = i+4 ) {
    b4 = _mm_loadu_ps(&b[i]);
    c4 = _mm_loadu_ps(&c[i]);
    a4 = _mm_mul_ps(b4, c4);
    _mm_storeu_ps(&a[i], a4);
  }
}

/***************** routine 1 *********************/

// in the following, size can have any positive value
float lab1_routine1(float * restrict a, float * restrict b,
		     int size) {
  float sum = 0.0;
  
  for ( int i = 0; i < size; i++ ) {
    sum = sum + a[i] * b[i];
  }
  return sum;
}

// insert vectorized code for routine1 here
float lab1_vectorized1(float * restrict a, float * restrict b,
		     int size) {
  // replace the following code with vectorized code
  float sum = 0.0;
  __m128 sum4 = _mm_setzero_ps(); // Accumulating sums vector

  int i; 
  for (i = 0; i <= size - 4; i += 4) {
    __m128 a4 = _mm_loadu_ps(&a[i]);
    __m128 b4 = _mm_loadu_ps(&b[i]);
    __m128 prod4 = _mm_mul_ps(a4, b4);
    sum4 = _mm_add_ps(sum4, prod4);
  }

  // Horizontally add the elements in sum4
  sum4 = _mm_hadd_ps(sum4, sum4);
  sum4 = _mm_hadd_ps(sum4, sum4);
  _mm_store_ss(&sum, sum4); // Store the result back into the scalar sum

  // Handle the remaining elements
  for (; i < size; i++) {
    sum += a[i] * b[i];
  }

  return sum;
}


/******************* routine 2 ***********************/

// in the following, size can have any positive value
void lab1_routine2(float * restrict a, float * restrict b, int size) {
  for ( int i = 0; i < size; i++ ) {
    a[i] = 1 - (1.0/(b[i]+1.0));
  }
}

// in the following, size can have any positive value
void lab1_vectorized2(float * restrict a, float * restrict b, int size) {
  // replace the following code with vectorized code
   int i;
  __m128 one = _mm_set1_ps(1.0f); // Vector of ones

  for (i = 0; i <= size - 4; i += 4) {
    __m128 b4 = _mm_loadu_ps(&b[i]); // Load 4 elements from b
    __m128 temp = _mm_add_ps(b4, one); // Add 1 to each element of b
    temp = _mm_div_ps(one, temp); // Take the reciprocal
    temp = _mm_sub_ps(one, temp); // Subtract from 1
    _mm_storeu_ps(&a[i], temp); // Store the result back into a
  }

  // Handle the remaining elements
  for (; i < size; i++) {
    a[i] = 1 - (1.0 / (b[i] + 1.0));
  }
}

/******************** routine 3 ************************/

// in the following, size can have any positive value
void lab1_routine3(float * restrict a, float * restrict b, int size) {
  for ( int i = 0; i < size; i++ ) {
    if ( a[i] < 0.0 ) {
      a[i] = b[i];
    }
  }
}

// in the following, size can have any positive value
void lab1_vectorized3(float * restrict a, float * restrict b, int size) {
  // replace the following code with vectorized code
 int i;
  __m128 zero = _mm_setzero_ps(); // Vector of zeros for comparison

  for (i = 0; i <= size - 4; i += 4) {
    __m128 a4 = _mm_loadu_ps(&a[i]); // Load 4 elements from a
    __m128 b4 = _mm_loadu_ps(&b[i]); // Load 4 elements from b
    __m128 mask = _mm_cmplt_ps(a4, zero); // Compare a < 0.0
    __m128 blended = _mm_blendv_ps(a4, b4, mask); // Blend based on the comparison
    _mm_storeu_ps(&a[i], blended); // Store the result back into a
  }

  // Handle the remaining elements
  for (; i < size; i++) {
    if (a[i] < 0.0) {
      a[i] = b[i];
    }
  }
}

/********************* routine 4 ***********************/

// hint: one way to vectorize the following code might use
// vector shuffle operations
void lab1_routine4(float * restrict a, float * restrict b,
		       float * restrict c) {
  for ( int i = 0; i < 2048; i = i+2  ) {
    a[i] = b[i]*c[i] - b[i+1]*c[i+1];
    a[i+1] = b[i]*c[i+1] + b[i+1]*c[i];
  }
}

void lab1_vectorized4(float * restrict a, float * restrict b,
		       float * restrict  c) {
  // replace the following code with vectorized code
  for (int i = 0; i < 2048; i += 4) {
    // Load 4 elements (2 complex numbers) from b and c
    __m128 b_vals = _mm_loadu_ps(&b[i]);
    __m128 c_vals = _mm_loadu_ps(&c[i]);

    // Separate real and imaginary parts for b and c
    __m128 b_reals = _mm_shuffle_ps(b_vals, b_vals, _MM_SHUFFLE(2, 2, 0, 0));
    __m128 b_imags = _mm_shuffle_ps(b_vals, b_vals, _MM_SHUFFLE(3, 3, 1, 1));
    __m128 c_reals = _mm_shuffle_ps(c_vals, c_vals, _MM_SHUFFLE(2, 2, 0, 0));
    __m128 c_imags = _mm_shuffle_ps(c_vals, c_vals, _MM_SHUFFLE(3, 3, 1, 1));

    // Perform complex multiplication: (ac - bd) + (ad + bc)i
    __m128 ac = _mm_mul_ps(b_reals, c_reals); // ac
    __m128 bd = _mm_mul_ps(b_imags, c_imags); // bd
    __m128 ad = _mm_mul_ps(b_reals, c_imags); // ad
    __m128 bc = _mm_mul_ps(b_imags, c_reals); // bc

    __m128 real_parts = _mm_sub_ps(ac, bd); // ac - bd
    __m128 imag_parts = _mm_add_ps(ad, bc); // ad + bc

    // Interleave the real and imaginary parts
    __m128 combined1 = _mm_unpacklo_ps(real_parts, imag_parts); // First pair
    __m128 combined2 = _mm_unpackhi_ps(real_parts, imag_parts); // Second pair

    // Store the results back to a
    _mm_storeu_ps(&a[i], combined1);
    _mm_storeu_ps(&a[i+2], combined2);
  }
}

/********************* routine 5 ***********************/

// in the following, size can have any positive value
void lab1_routine5(unsigned char * restrict a,
		    unsigned char * restrict b, int size) {
  for ( int i = 0; i < size; i++ ) {
    a[i] = b[i];
  }
}

void lab1_vectorized5(unsigned char * restrict a,
		       unsigned char * restrict b, int size) {
  // replace the following code with vectorized code
    int i;

  // Process 16 bytes at a time
  for (i = 0; i <= size - 16; i += 16) {
    __m128i tmp = _mm_loadu_si128((__m128i*)&b[i]); // Load 16 bytes from b
    _mm_storeu_si128((__m128i*)&a[i], tmp); // Store 16 bytes into a
  }

  // Handle any remaining bytes
  for (; i < size; i++) {
    a[i] = b[i];
  }
}

/********************* routine 6 ***********************/

void lab1_routine6(float * restrict a, float * restrict b,
		       float * restrict c) {
  a[0] = 0.0;
  for ( int i = 1; i < 1023; i++ ) {
    float sum = 0.0;
    for ( int j = 0; j < 3; j++ ) {
      sum = sum +  b[i+j-1] * c[j];
    }
    a[i] = sum;
  }
  a[1023] = 0.0;
}

void lab1_vectorized6(float * restrict a, float * restrict b,
		       float * restrict c) {
  // replace the following code with vectorized code
  a[0] = 0.0;
	__m128 c0_4 = _mm_load1_ps(&c[0]);
	__m128 c1_4 = _mm_load1_ps(&c[1]);
	__m128 c2_4 = _mm_load1_ps(&c[2]);
	int i;
  	for ( i = 1; i < 1023 - 3; i+= 4) {
		__m128 b0to3 = _mm_loadu_ps(&b[i-1]);
		__m128 b1to4 = _mm_loadu_ps(&b[i]);
		__m128 b2to5 = _mm_loadu_ps(&b[i+1]);
		__m128 product0 = _mm_mul_ps(c0_4, b0to3);
		__m128 product1 = _mm_mul_ps(c1_4, b1to4);
		__m128 product2 = _mm_mul_ps(c2_4, b2to5);
		__m128 sum4 = _mm_add_ps(product0, product1);
		sum4 = _mm_add_ps(sum4, product2);
		_mm_storeu_ps(&(a[i]), sum4);
  	}
  	for (  i = i  ; i < 1023; i++ ) {
    		float sum = 0.0;
    		sum = sum +  b[i-1] * c[0];
    		sum = sum +  b[i] * c[1];
    		sum = sum +  b[i+1] * c[2];
    		a[i] = sum;
  	}
  	a[1023] = 0.0;
}



