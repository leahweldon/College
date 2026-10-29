#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include "cond.c"


int pnum;  // number updated when producer runs.
int csum;  // sum computed using pnum when consumer runs.
int x = 0; // initalising variable 

pthread_mutex_t mutex = PTHREAD_MUTEX_INITIALIZER;
pthread_cond_t cond = PTHREAD_COND_INITIALIZER;

int (*pred)(int); // predicate indicating if pnum is to be consumed

int produceT() {
  scanf("%d",&pnum); // read a number from stdin
  return pnum;
}

void *Produce(void *a) {
  int p;

  p = 1;
  while (p) {
    
    printf("@P-READY\n");
    pthread_mutex_lock(&mutex);  // acquire the mutex before producing data
    printf("@P-START\n");        // print statement to make sure producer starts executing
        while (x == 1) {
            pthread_cond_wait(&cond, &mutex);
        }
    p = produceT();
    x = 1;
    printf("@PRODUCED %d\n",p);
    pthread_cond_signal(&cond); // signal the consumer thread that new data is available
    pthread_mutex_unlock(&mutex);  // release the mutex after producing data
  }
  printf("@P-EXIT\n");
  pthread_exit(NULL);
} 



int consumeT() {
  if ( pred(pnum) ) { csum += pnum; }
  return pnum;
}

void *Consume(void *a) {
  int p;

  p = 1;
  while (p) {
    printf("@C-READY\n");
    pthread_mutex_lock(&mutex);  // aquire the mutex before producing data
    printf("@P-START\n");        // To see if consumer starts executing
    while (x == 0) {
      pthread_cond_wait(&cond, &mutex);
    }
    p = consumeT();
    x = 0;
    printf("@CONSUMED %d\n",csum);
    pthread_cond_signal(&cond);  // signal the producer thread that new data is available
    pthread_mutex_unlock(&mutex);  // release the mutex after producing data
  }
  printf("@C-EXIT\n");
  pthread_exit(NULL);
}


int main (int argc, const char * argv[]) {
  // the current number predicate
  static pthread_t prod,cons;
	long rc;

  pred = &cond1;
  if (argc>1) {
    if      (!strncmp(argv[1],"2",10)) { pred = &cond2; }
    else if (!strncmp(argv[1],"3",10)) { pred = &cond3; }
  }


  pnum = 999;
  csum=0;
  srand(time(0));
  
  printf("@P-CREATE\n");
 	rc = pthread_create(&prod,NULL,Produce,(void *)0);
	if (rc) {
			printf("@P-ERROR %ld\n",rc);
			exit(-1);
		}
  printf("@C-CREATE\n");
 	rc = pthread_create(&cons,NULL,Consume,(void *)0);
	if (rc) {
			printf("@C-ERROR %ld\n",rc);
			exit(-1);
		}

  printf("@P-JOIN\n");
  pthread_join( prod, NULL);
  printf("@C-JOIN\n");
  pthread_join( cons, NULL);


  printf("@CSUM=%d.\n",csum);

  return 0;
} 