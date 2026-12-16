#include <stdio.h>
#include <pthread.h>
#include <unistd.h>

int turn = 0; // indica de quem ´e a vez
int wants[2] = {0, 0}; // indica se a tarefa i quer acessar a se¸c~ao cr´ıtica
int saldo = 100;

void enter(int task) { // task pode valer 0 ou 1
    int other = 1 - task; // indica a outra tarefa
    wants[task] = 1; // task quer acessar a se¸c~ao cr´ıtica
    turn = other;
    while ((turn == other) && wants[other]) {
    // espera ocupada
    }
}

void leave(int task) {
    wants[task] = 0; // task libera a se¸c~ao cr´ıtica
}

void* depositar(void* arg) {
    int task_id = *(int*)arg;
    int valor = (task_id == 0) ? 50 : 30;
    enter(task_id);

    int temp = saldo; 
    usleep(100);
    temp += valor; // Passo 2: Soma
    saldo = temp; // Passo 3: Escrita
    leave(task_id);

    return NULL;
}
int main() {
    pthread_t t1, t2;
    int v1 = 50, v2 = 30;
    int id_task1 = 0 , id_task2 = 1;

    pthread_create(&t1, NULL, depositar, &id_task1);
    pthread_create(&t2, NULL, depositar, &id_task2);

    pthread_join(t1, NULL);
    pthread_join(t2, NULL);

    printf("Saldo final esperado: 180\n");
    printf("Saldo final obtido: %d\n", saldo);
    return 0;
}