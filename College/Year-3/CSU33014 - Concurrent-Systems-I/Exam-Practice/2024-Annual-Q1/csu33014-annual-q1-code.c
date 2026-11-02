//
// CSU33014 Annual Exam, April 2024
// Question 1
//

// Please examine version each of the following routines with names
// starting 'routine_'. Where the routine can be vectorized, please
// replace the corresponding 'vectorized' version using SSE vector
// intrinsics. Where it cannot be vectorized please explain why.

// To illustrate what you need to do, routine_0 contains a
// non-vectorized piece of code, and vectorized_0 shows a
// corresponding vectorized version of the same code.

// Note that to simplify testing, I have put a copy of the original
// non-vectorized code in the vectorized version of the code for
// routines 1 to 6. This allows you to easily see what the output of
// the program looks like when the original and vectorized version of
// the code produce equivalent output.

// Note the restrict qualifier in C indicates that "only the pointer
// itself or a value directly derived from it (such as pointer + 1)
// will be used to access the object to which it points".


#include <immintrin.h>
#include <stdio.h>

#include "csu33014-annual-q1-code.h"


/****************  routine 0 *******************/

// Here is an example routine that should be vectorized
void Q1_routine_0(float * restrict a, float * restrict b, float * restrict c) {
  for (int i = 0; i < 1024; i++ ) {
    a[i] = b[i] * c[i];
  }
}

// here is a vectorized solution for the example above
void Q1_vectorized_0(float * restrict a, float * restrict b, float * restrict c) {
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
void Q1_routine_1(float * restrict a, float * restrict b, int size) { 
  for ( int i = 0; i < size-1; i++ ) {
    a[i] = b[i] * b[i+1];
  }
}

// in the following, size can have any positive value
void Q1_vectorized_1(float * restrict a, float * restrict b, int size) {
  __m128 b4_current, b4_next, a4;
    int i;
    
                                                  // Processing 4 elements at one time
    for (i = 0; i < size - 4; i += 4) {
        b4_current = _mm_loadu_ps(&b[i]);         // Load 4 elements from b at i = i
        b4_next = _mm_loadu_ps(&b[i + 1]);        // Load 4 elements from b  at i = i+1

        a4 = _mm_mul_ps(b4_current, b4_next);     // Current vector elements multiplied by next vector elements
        
        _mm_storeu_ps(&a[i], a4);                 // Store result in array a
    }

    for (; i < size - 1; i++) {                   // Handle remainder if size is not divisible by 4 at end of loop
        a[i] = b[i] * b[i + 1];
    }
}


/******************* routine 2 ***********************/

// in the following, size can have any positive value
float Q1_routine_2(float * restrict a, int size) {
  float x = 0.0;
  float y = 0.0;
  float z = 0.0;

  for ( int i = 0; i < size; i = i + 3 ) {
    x = x + a[i];
    y = y + a[i+1];
    z = z + a[i+2];
  }
  return x + y * 10.0 + z * 100;
}

// in the following, size can have any positive value
float Q1_vectorized_2(float * restrict a, int size) {
    __m128 vecX = _mm_setzero_ps();           // Vector accum for x
    __m128 vecY = _mm_setzero_ps();            // Vector accum for y
    __m128 vecZ = _mm_setzero_ps();            // Vector accum for z

    int i;
    for (i = 0; i + 11 < size; i += 12) {       // Loading elements from a, 12 at a time       
        __m128 a0 = _mm_loadu_ps(&a[i]);
        __m128 a1 = _mm_loadu_ps(&a[i+4]);
        __m128 a2 = _mm_loadu_ps(&a[i+8]);

        vecX = _mm_add_ps(vecX, _mm_setr_ps(a[i], a[i+3], a[i+6], a[i+9]));     // Summing elements
        vecY = _mm_add_ps(vecY, _mm_setr_ps(a[i+1], a[i+4], a[i+7], a[i+10]));
        vecZ = _mm_add_ps(vecZ, _mm_setr_ps(a[i+2], a[i+5], a[i+8], a[i+11]));
    }

    vecX = _mm_hadd_ps(vecX, vecX);          // Horizontal add for each vector
    vecX = _mm_hadd_ps(vecX, vecX);
    vecY = _mm_hadd_ps(vecY, vecY);
    vecY = _mm_hadd_ps(vecY, vecY);
    vecZ = _mm_hadd_ps(vecZ, vecZ);
    vecZ = _mm_hadd_ps(vecZ, vecZ);

    float x = _mm_cvtss_f32(vecX);          // Extract results
    float y = _mm_cvtss_f32(vecY);
    float z = _mm_cvtss_f32(vecZ);

    for (; i < size; i += 3) {           // Loop to deal with remaining elements 
        x += (i < size) ? a[i] : 0;
        y += (i+1 < size) ? a[i+1] : 0;
        z += (i+2 < size) ? a[i+2] : 0;
    }

    return x + y * 10.0 + z * 100.0;  // Final Calc

}



/******************** routine 3 ************************/

// in the following, size can have any positive value
void Q1_routine_3(float * restrict a, float * restrict b, int size) {
  for ( int i = 0; i < size; i++ ) {
    if ( a[i] > b[i] ) {
      a[i] = a[i] / b[i];
    }
    else if ( a[i] < b[i] ) {
      b[i] = b[i] / a[i];
    }
    else {
      a[i] = 0.5;
      b[i] = -0.5;
    }
  }
}

// in the following, size can have any positive value
void Q1_vectorized_3(float * restrict a, float * restrict b, int size) {
    int i;
    __m128 a4, b4, result;
    __m128 mask1, mask2, maskEqual;
    const __m128 const_half = _mm_set1_ps(0.5f);
    const __m128 const_neg_half = _mm_set1_ps(-0.5f);

    for (i = 0; i < size - 3; i += 4) {           // Process 4 elements at a time 
        a4 = _mm_loadu_ps(&a[i]);               // Load elements from a
        b4 = _mm_loadu_ps(&b[i]);               // Load elements from b

                                        // Comparing elements: mask1 for a[i] > b[i], mask2 for a[i] < b[i]
        mask1 = _mm_cmpgt_ps(a4, b4); // Create mask where a4 elements are greater than b4
        mask2 = _mm_cmplt_ps(a4, b4); // Create mask where a4 elements are less than b4

        // Create mask for equal elem
        maskEqual = _mm_andnot_ps(_mm_or_ps(mask1, mask2), _mm_cmpeq_ps(a4, b4)); 

        // Case 1: a[i] > b[i]
        result = _mm_div_ps(a4, b4);
        a4 = _mm_blendv_ps(a4, result, mask1);

        // Case 2: a[i] < b[i]
        result = _mm_div_ps(b4, a4);
        b4 = _mm_blendv_ps(b4, result, mask2);

        // Case 3: a[i] == b[i]
        a4 = _mm_blendv_ps(a4, const_half, maskEqual);
        b4 = _mm_blendv_ps(b4, const_neg_half, maskEqual);

        _mm_storeu_ps(&a[i], a4);     // Storing results
        _mm_storeu_ps(&b[i], b4);
    }

    for (; i < size; i++) {             // Handling remaining elements that don't fit into a multiple of 4
        if (a[i] > b[i]) {
            a[i] = a[i] / b[i];
        } else if (a[i] < b[i]) {
            b[i] = b[i] / a[i];
        } else {
            a[i] = 0.5;
            b[i] = -0.5;
        }
    }
}

/********************* routine 4 ***********************/

void Q1_routine_4(float * restrict a) {
  for ( int i = 0; i < 2048; i = i + 4 ) {
    float temp = a[i];
    a[i] = a[i+3];
    a[i+3] = a[i+2];
    a[i+2] = a[i+1];
    a[i+1] = temp;
  }
}

void Q1_vectorized_4(float * a) {
 __m128 vec;

    for (int i = 0; i < 2048; i += 4) {
        vec = _mm_loadu_ps(&a[i]);        // Load elements into vec

        vec = _mm_shuffle_ps(vec, vec, _MM_SHUFFLE(2, 1, 0, 3));   //Shuffle elements to right

        _mm_storeu_ps(&a[i], vec);    //Store
    }
}

/********************* routine 5 ***********************/

// in the following, size can have any positive value
void Q1_routine_5(unsigned char * restrict a, unsigned char * restrict b,
                  unsigned char * restrict c, int size) {
  for ( int i = 0; i < size; i++ ) {
    unsigned char out = '\0';
    for ( int j = 0; j < 8; j++ ) {
      out = out | (b[i] & (1 << j)) & (c[i] & 1 << j);
    }
    a[i] = out;
  }
}

// in the following, size can have any positive value
void Q1_vectorized_5(unsigned char * restrict a, unsigned char * restrict b,
                     unsigned char * restrict c, int size) {
  int i;
  __m128i vecB, vecC, vecOut;

  for(i = 0; i < size - 15; i +=16){
    vecB = _mm_loadu_si128((__m128i*)&b[i]);      // Load 16 bytes from both array b and c
    vecC = _mm_loadu_si128((__m128i*)&c[i]);

    vecOut = _mm_and_si128(vecB, vecC);           // Bitwise AND Operation

    _mm_storeu_si128((__m128i*)&a[i], vecOut);    // Store result in array a
  }

  for (; i < size; i++) {                     // Handling remaining bytes
        unsigned char out = 0;
        for (int j = 0; j < 8; j++) {
            out |= (b[i] & (1 << j)) & (c[i] & (1 << j));
        }
        a[i] = out;
  }
}
  

/********************* routine 6 ***********************/


void Q1_routine_6(float * restrict a, float * restrict b, float * restrict c) {
  for ( int i = 0; i < 1024; i++ ) {
    int stop = 10;
    a[i] = b[i];
    while ( a[i] > 7 ) {
      stop--;
      if ( c[i] > 1 ) {
	a[i] = a[i] / c[i];
      }
      else if ( c[i] <= 1 ) {
	a[i] = a[i] * c[i];
      }
      if ( stop == 0 ) {
	break;
      }
    }
  }
}


void Q1_vectorized_6(float * restrict a, float * restrict b, float * restrict c) {
  __m128 vec7 = _mm_set1_ps(7.0f);
    __m128 vec1 = _mm_set1_ps(1.0f);
    __m128 *vecA = (__m128*)a;
    __m128 *vecB = (__m128*)b;
    __m128 *vecC = (__m128*)c;

    for (int i = 0; i < 1024 / 4; i++) {
        vecA[i] = vecB[i];                    // Copy elem from b to a
        __m128 vecStop = _mm_set1_ps(10.0f);      // Stop count is 10

        __m128 maskAllTrue = _mm_set1_ps(1.0f);
        while (1) {
            __m128 vecA_gt_7 = _mm_cmpgt_ps(vecA[i], vec7);   // Compare elements a > 7
            int mask = _mm_movemask_ps(vecA_gt_7);
            if (mask == 0) break;                             // Exit if no elements > 7

            __m128 vecC_gt_1 = _mm_cmpgt_ps(vecC[i], vec1);    // Check if c > 1
            __m128 vecC_le_1 = _mm_cmple_ps(vecC[i], vec1);    // Check if c <= 1

            __m128 resultDiv = _mm_div_ps(vecA[i], vecC[i]);   // Division a / c
            __m128 resultMul = _mm_mul_ps(vecA[i], vecC[i]);   // Multiplication a * c

            vecA[i] = _mm_or_ps(_mm_and_ps(vecA_gt_7, _mm_blendv_ps(resultMul, resultDiv, vecC_gt_1)), _mm_andnot_ps(vecA_gt_7, vecA[i]));

            vecStop = _mm_sub_ps(vecStop, maskAllTrue); // Decrement stops
            __m128 zeroStop = _mm_cmple_ps(vecStop, _mm_setzero_ps()); // Check if stop counter <= 0
            if (_mm_movemask_ps(zeroStop) != 0) break; // Exit if any stop reaches 0 or below
        }
    }
}
