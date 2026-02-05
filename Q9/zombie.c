#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int i;
    for (i = 0; i < 3; i++) {
        if (fork() == 0) {
            printf("Child process PID: %d\n", getpid());
            return 0;
        }
    }

    sleep(10);   // children become zombies for a while
    while (wait(NULL) > 0);
    printf("Parent cleaned all zombie processes\n");

    return 0;
}
