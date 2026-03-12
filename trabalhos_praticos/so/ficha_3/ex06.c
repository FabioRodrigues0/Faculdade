#include <stdio.h>

int main() {
    char avo = '0';

    printf("%c\n", avo);
    printf("├── %c_1\n", avo);
    printf("│   └── %c_1_1\n", avo);
    printf("└── %c_2\n", avo);
    printf("    └── %c_2_2\n", avo);

    return 0;
}
