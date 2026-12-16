#include <stdio.h>
#include <pthread.h>
#include <unistd.h>

int saldo = 100;
int num_tasks = 2;
int turn = 0; 

void enter(int task) {
    while (turn != task){
    }
}

void leave(){
    turn = (turn + 1) % num_tasks; // passa para a pr´oxima tarefa
}

void* depositar(void* arg) {
    int task_id = *(int*)arg;
    int valor = (task_id == 0) ? 50 : 30;

    enter(task_id);
    int temp = saldo; 
    usleep(100);
    temp += valor;
    saldo = temp; 

    leave(task_id);
    return NULL;
}


int main() {
    pthread_t t1, t2;
    int index_t1 = 0, index_t2 = 1; 

    pthread_create(&t1, NULL, depositar, &index_t1);
    pthread_create(&t2, NULL, depositar, &index_t2);

    pthread_join(t1, NULL);
    pthread_join(t2, NULL);

    printf("Saldo final esperado: 180\n");
    printf("Saldo final obtido: %d\n", saldo);

    return 0;
}