#include <stdio.h>
#include <stdlib.h>
#include "task.h"
#include "storage.h"

int main() {
    Task *head = NULL;
    int choice;
    int id_counter = 1;

    load_tasks(&head);

    while (1) {
        printf("\n--- TASK MANAGER ---\n");
        printf("1. Adicionar tarefa\n");
        printf("2. Listar tarefas\n");
        printf("3. Guardar e sair\n");
        printf("Escolha: ");
        scanf("%d", &choice);

        if (choice == 1) {
            char title[100];
            int priority;

            printf("Titulo: ");
            scanf(" %[^\n]", title);

            printf("Prioridade (1-5): ");
            scanf("%d", &priority);

            Task *new_task = create_task(id_counter++, title, priority);
            add_task(&head, new_task);

        } else if (choice == 2) {
            list_tasks(head);

        } else if (choice == 3) {
            save_tasks(head);
            free_tasks(head);
            break;

        } else {
            printf("Opção inválida.\n");
        }
    }

    return 0;
}