#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "task.h"

Task* create_task(int id, const char *title, int priority) {
    Task *new_task = malloc(sizeof(Task));
    if (!new_task) {
        printf("Erro de alocação.\n");
        exit(1);
    }

    new_task->id = id;
    strcpy(new_task->title, title);
    new_task->priority = priority;
    new_task->status = TODO;
    new_task->next = NULL;

    return new_task;
}

void add_task(Task **head, Task *new_task) {
    if (*head == NULL) {
        *head = new_task;
        return;
    }

    Task *temp = *head;
    while (temp->next != NULL)
        temp = temp->next;

    temp->next = new_task;
}

void list_tasks(Task *head) {
    while (head != NULL) {
        printf("[%d] %s | Prioridade: %d | %s\n",
               head->id,
               head->title,
               head->priority,
               head->status == TODO ? "TODO" : "DONE");

        head = head->next;
    }
}

void free_tasks(Task *head) {
    Task *temp;
    while (head != NULL) {
        temp = head;
        head = head->next;
        free(temp);
    }
}