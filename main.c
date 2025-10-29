#include <stdio.h>

extern unsigned long factorial(unsigned long n);

int main() {
    unsigned long n;
    printf("Enter a number: ");
    scanf("%lu", &n);

    unsigned long result = factorial(n);
    printf("Factorial of %lu = %lu\n", n, result);

    return 0;
}
