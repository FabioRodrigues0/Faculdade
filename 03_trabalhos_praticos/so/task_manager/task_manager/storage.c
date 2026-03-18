#include <stdio.h>
#include <string.h>
#include "storage.h"

#define FILE_NAME "tasks.txt"

void save_tasks(Task *head) {
    FILE *file = fopen(FILE_NAME, "w");
    if (!file) {
        printf("Erro ao abrir ficheiro.\n");
        return;
    }

    while (head != NULL) {
        fprintf(file, "%d;%s;%d;%d\n",
                head->id,
                head->title,
                head->priority,
                head->status);
        head = head->next;
    }

    fclose(file);
}

void load_tasks(Task **head) {
    FILE *file = fopen(FILE_NAME, "r");
    if (!file) return;

    int id, priority, status;
    char title[100];

    while (fscanf(file, "%d;%99[^;];%d;%d\n",
                  &id, title, &priority, &status) == 4) {

        Task *new_task = create_task(id, title, priority);
        new_task->status = status;
        add_task(head, new_task);
    }

    fclose(file);
}
