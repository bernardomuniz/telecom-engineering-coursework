#include <stdio.h>
#include <pthread.h>
#include <unistd.h>


int saldo = 100;
int lock = 0; // vari´avel de trava

void enter(int *lock){ // passa o endere¸co da trava
    while (__sync_lock_test_and_set(lock,1)) {
    // espera ocupada sobre a trava
    }
}

void leave(int *lock) {
    *lock = 0; // libera a se¸c~ao cr´ıtica
}

void* depositar(void* arg) {
    int task_id = *(int*)arg;
    int valor = (task_id == 0) ? 50 : 30;
    enter(&lock);

    int temp = saldo; 
    usleep(100);
    temp += valor; // Passo 2: Soma
    saldo = temp; // Passo 3: Escrita
    leave(&lock);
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