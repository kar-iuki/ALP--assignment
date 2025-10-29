#include <stdio.h>

// Function to calculate factorial
unsigned long long factorial(int n) {
    if (n < 0) {
        return 0; // Factorial is not defined for negative numbers
    }
    
    if (n == 0) {
        return 1;
    }

    unsigned long long fact = 1;
    int i;
    for (i = 1; i <= n; i++) {
        fact = fact * i;
    }
    return fact;
}

int main() {
    int num;
    unsigned long long result;


    printf("Enter a non-negative integer: ");
    scanf("%d", &num);

    if (num < 0) {
        printf("Factorial is not defined for negative numbers.\n");
    } else {
        // Calculate the factorial
        result = factorial(num);
        
        printf("Factorial of %d = %llu\n", num, result);
    }

    return 0;
}