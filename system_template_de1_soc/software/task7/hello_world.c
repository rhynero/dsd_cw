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
#undef ALT_CI_CORDIC_V1_0

#define ALT_CI_FP_ADD_SINGLE_0(A,B) __builtin_custom_fnff(ALT_CI_FP_ADD_SINGLE_0_N,(A),(B))
#define ALT_CI_FP_MUL_SINGLE_0(A,B) __builtin_custom_fnff(ALT_CI_FP_MUL_SINGLE_0_N,(A),(B))
#define ALT_CI_FP_SUB_SINGLE_0(A,B) __builtin_custom_fnff(ALT_CI_FP_SUB_SINGLE_0_N,(A),(B))
#define ALT_CI_CORDIC_V1_0(A) __builtin_custom_fnf(ALT_CI_CORDIC_V1_0_N,(A))

// Test case 1
#define step 5
#define N 52

// Test case 2
//#define step 1/8.0
//#define N 2041

//Test case 3
//#define step 1/256.0
//#define N 65281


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

	for(i=1; i<M; i++){

		float rhs = ALT_CI_FP_SUB_SINGLE_0(x[i],128);
		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,0.0078125);
		rhs = ALT_CI_CORDIC_V1_0(rhs);
		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
		rhs = ALT_CI_FP_ADD_SINGLE_0(rhs, 0.5);
		rhs = ALT_CI_FP_MUL_SINGLE_0(rhs,x[i]);
		sum = ALT_CI_FP_ADD_SINGLE_0(sum, rhs);
	}


	return sum;

}

int main()
{
  printf("Task 7!\n");

  // Define input vector
  float x[N];

  // Returned result
  float y;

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
