#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main(int argc, char* argv[]){
  
    
    unsigned int pid = fork();
    
    if (pid == 0){
      execl("/usr/bin/ls", "/usr/bin/ls");
      printf("child (%u) \n", getpid());
    }
    else{
      waitpid(pid, NULL, 0);
      printf("parent (%u :: child pid = %u )\n", getpid(), pid);
    }
  
  return 0;
}
