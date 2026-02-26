#ifndef TASK_H
#define TASK_H

typedef enum {
    TODO = 0,
    DONE = 1
} Status;

typedef struct Task {
    int id;
    char title[100];
    int priority;
    Status status;
    struct Task *next;
} Task;

/* Operações */
Task* create_task(int id, const char *title, int priority);
void add_task(Task **head, Task *new_task);
void list_tasks(Task *head);
void free_tasks(Task *head);

#endif