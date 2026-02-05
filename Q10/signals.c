#include <stdio.h>
#include <signal.h>
#include <unistd.h>
#include <stdlib.h>
#include <sys/wait.h>

void handler(int sig) {
    if (sig == SIGTERM)
        printf("Parent received SIGTERM\n");
    else if (sig == SIGINT)
        printf("Parent received SIGINT\n");
    exit(0);
}

int main() {
    signal(SIGTERM, handler);
    signal(SIGINT, handler);

    if (fork() == 0) {
        sleep(5);
        kill(getppid(), SIGTERM);
        exit(0);
    }

    if (fork() == 0) {
        sleep(10);
        kill(getppid(), SIGINT);
        exit(0);
    }

    while (1) pause();
}
