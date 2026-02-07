#include "stdio.h"

void main() {

  int num1, num2, sum;
  float float1,float2, sum2;
  char str[32];

  // Display the program title
  PRINTF("Program: Add Two Numbers\n");

  while (1) {

    PRINTF("------------------------------\n");

    // Prompt for the first number
    PRINTF("Enter first number: ");
    READ("%d", &num1);

    // Prompt for the second number
    PRINTF("Enter second number: ");
    READ("%d", &num2);

    // Calculate the sum
    sum = num1 + num2;

    // Display the result
    PRINTF("%d + %d = %d \n", num1, num2, sum);

    // Prompt for the first number
    PRINTF("Enter first float number: ");
    READ("%f", &float1);

    // Prompt for the second number
    PRINTF("Enter second float number: ");
    READ("%f", &float2);

    // Calculate the sum
    sum2 = float1 + float2;

    // Display the result
    PRINTF("%f + %f = %f \n", float1, float2, sum2);
  }
}