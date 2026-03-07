#include <stdlib.h>
#include <sys/alt_stdio.h>
#include <sys/alt_alarm.h>
#include <sys/times.h>
#include <alt_types.h>
#include <system.h>
#include <stdio.h>
#include <unistd.h>
#include <math.h>



// define new macros
#undef ALT_CI_FP_ADD_SINGLE_0
#undef ALT_CI_FP_SUB_SINGLE_0
#undef ALT_CI_FP_MUL_SINGLE_0

#define ALT_CI_FP_ADD_SINGLE_0(A,B) __builtin_custom_fnff(ALT_CI_FP_ADD_SINGLE_0_N,(A),(B))
#define ALT_CI_FP_MUL_SINGLE_0(A,B) __builtin_custom_fnff(ALT_CI_FP_MUL_SINGLE_0_N,(A),(B))
#define ALT_CI_FP_SUB_SINGLE_0(A,B) __builtin_custom_fnff(ALT_CI_FP_SUB_SINGLE_0_N,(A),(B))

///////////////////////////////////////////////////////////
////pi
//#define PI 3.14159265358979323846f
//#define TWO_PI 6.2831853071795864769f
//
//// cos Lut
//#define FULL_LUT 1024 //was 1024
//#define QUARTER_LUT (FULL_LUT/4)
//const int n_bits = (int)log2(QUARTER_LUT);
//
//const float LUT_SIZE = (float)QUARTER_LUT;
//const float SCALE = FULL_LUT / TWO_PI;
//
//
//float cos_q[QUARTER_LUT];
//
//void init_cos_lut(void)
//{
//    for(int i=0;i<QUARTER_LUT;i++)
//    {
//        float a = (PI/2.0f) * i / QUARTER_LUT;
//        cos_q[i] = cosf(a);
//    }
//}

// lookup implementation
//float lut_cos(float x)
//{
//    // wrap angle to [0, 2pi)
//    while(x < 0) x += 6.2831853f;
//    while(x >= 6.2831853f) x -= 6.2831853f;
//
//    // scale to table
//    int idx = (int)(x * (FULL_LUT / 6.2831853f));
//
//    int quad = idx >> 8;      // /256
//    int pos  = idx & 0xFF;   // %256
//
//    float v;
//
//    switch(quad)
//    {
//        case 0:
//            v = cos_q[pos];
//            break;
//
//        case 1:
//            v = -cos_q[255 - pos];
//            break;
//
//        case 2:
//            v = -cos_q[pos];
//            break;
//
//        default:
//            v = cos_q[255 - pos];
//            break;
//    }
//
//    return v;
//}

//float lut_cos_hw(float x) {
//    // scale x -> LUT range
//    float fidx = ALT_CI_FP_MUL_SINGLE_0(x, SCALE); //scales
//    int idx = (int)fidx;              // integer LUT index
//    idx &= FULL_LUT-1;        				// wrap FULL-1
//    int quadrant = idx >> n_bits;          // top 2 bits for quadrant // bits-2
//    idx = idx & (QUARTER_LUT-1);                 // lower 8 bits -> 0-255 //quarter-1
//
//    float c = cos_q[idx];           // LUT access for Q0
//
//    // quadrant-based sign / mirroring using hardware FP
//    switch(quadrant) {
//        case 1: c = ALT_CI_FP_SUB_SINGLE_0(0.0f, cos_q[QUARTER_LUT-1 - idx]); break;
//        case 2: c = ALT_CI_FP_SUB_SINGLE_0(0.0f, cos_q[idx]); break;
//        case 3: c = cos_q[QUARTER_LUT-1 - idx]; break;
//    }
//
//    return c;
//}

//////////////////////////////////////////////////////////////////

// Test case 1
//#define step 5
//#define N 52

// Test case 2
//#define step 1/8.0
//#define N 2041

//Test case 3
#define step 1/256.0
#define N 65281


// Generates the vector x and stores it in the memory
void generateVector(float x[N])
{
	int i;
	x[0] = 0;
	for (i=1; i<N; i++)
		x[i] = x[i-1] + step;
}

float sumVector(float x[], int M)
{
	// YOUR CODE GOES HERE
	float sum=0;

	int i;
	float temp = 0.2;
	////////////////////////////////////////////////////
	//Profiling
	for(i=1; i<N; i++){

		sum = cos(sum);
		sum = ALT_CI_FP_ADD_SINGLE_0(sum, temp);
	}
	return sum;
	////////////////////////////////////////////////////


//	for(i=1; i<M; i++){
//		sum = sum + x[i] + x[i]*x[i]*x[i] ;
//	}
//	for(i=1; i<M; i++){
//		sum = sum + 0.5*x[i] + x[i]*x[i]*x[i]*cosf((x[i]-128)/128) ;
//	}
//	return sum;

//	for(i=1; i<M; i++){
//
//		float rhs = ALT_CI_FP_SUB_SINGLE_0(x[i],128);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,0.0078125);
//		rhs = cosf(rhs);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		rhs = ALT_CI_FP_ADD_SINGLE_0(rhs, 0.5);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		sum = ALT_CI_FP_ADD_SINGLE_0(sum, rhs);
//	}

//	for(i=1; i<M; i++){
//
//		float rhs = ALT_CI_FP_SUB_SINGLE_0(x[i],128);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,0.0078125);
//		rhs = lut_cos_hw(rhs);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		rhs = ALT_CI_FP_ADD_SINGLE_0(rhs, 0.5);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		sum = ALT_CI_FP_ADD_SINGLE_0(sum, rhs);
//	}

//	for(i=1; i<M; i++){
//
//		float rhs = ALT_CI_FP_SUB_SINGLE_0(x[i],128);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,0.0078125);
//
//		float x2 = ALT_CI_FP_MUL_SINGLE_0(rhs, rhs);        // x^2
//		float x4 = ALT_CI_FP_MUL_SINGLE_0(x2, x2);     // x^4
//		float x6 = ALT_CI_FP_MUL_SINGLE_0(x4, x2);     // x^6
//		float x8 = ALT_CI_FP_MUL_SINGLE_0(x4, x4);     // x^8
////		float x10 = ALT_CI_FP_MUL_SINGLE_0(x8, x2);     // x^8
//
//		float t1 = ALT_CI_FP_MUL_SINGLE_0(x2, 0.5f);             // x^2 / 2
//		float t2 = ALT_CI_FP_MUL_SINGLE_0(x4, 0.0416666667f);   // x^4 / 24
//		float t3 = ALT_CI_FP_MUL_SINGLE_0(x6, 0.0013888889f);   // x^6 / 720
//		float t4 = ALT_CI_FP_MUL_SINGLE_0(x8, 0.000024801587f); // x^8 / 40320
////		float t5 = ALT_CI_FP_MUL_SINGLE_0(x10, 0.000000275573192f); // x^10 / 40320
//
//
//		float c = ALT_CI_FP_SUB_SINGLE_0(1.0f, t1);
//		c = ALT_CI_FP_ADD_SINGLE_0(c, t2);
//		c = ALT_CI_FP_SUB_SINGLE_0(c, t3);
//		c = ALT_CI_FP_ADD_SINGLE_0(c, t4);
////		c = ALT_CI_FP_SUB_SINGLE_0(c, t5);
//
//		rhs = ALT_CI_FP_MUL_SINGLE_0(c,x[i]);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		rhs = ALT_CI_FP_ADD_SINGLE_0(rhs, 0.5);
//		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
//		sum = ALT_CI_FP_ADD_SINGLE_0(sum, rhs);
//	}
//

//	printf("%f\n", sum);

	return sum;

}

int main()
{
  printf("Task 6!\n");

  // Define input vector
  float x[N];

  // Returned result
  float y;

  // initialise cos lut
//  init_cos_lut();

  generateVector(x);

  // The following is used for timing
  clock_t exec_t1, exec_t2;

  exec_t1 = times(NULL); // get system time before starting the process

  // The code that you want to time goes here
  y = sumVector(x, N);

  // till here
  exec_t2 = times(NULL); // get system time after finishing the process

  printf("T1: %lu\n", exec_t1);
  printf("T2: %lu\n", exec_t2);
  printf("Time (in ms): %lu\n", exec_t2-exec_t1);


//  y = y/1024.0;

  printf("Result: %f \n", y);

  return 0;
}
