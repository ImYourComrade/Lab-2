#include <stdio.h>
#include <string.h>

// protype for assembly file
extern long cal_hamming(char *str1, char *str2);

int main() {
    char str1[256];
    char str2[256];

    // User input
    printf("Enter first string: ");
    fgets(str1, sizeof(str1), stdin);

    printf("Enter second string: ");
    fgets(str2, sizeof(str2), stdin);

    // Removes the newline character (can cause hamming distance to increase 
    // unintentionally)
    str1[strcspn(str1, "\n")] = 0;
    str2[strcspn(str2, "\n")] = 0;

    // Calls assembly file
    long distance = cal_hamming(str1, str2);

    printf("The Hamming distance is: %ld", distance);
    printf("\n");

    return 0;
}