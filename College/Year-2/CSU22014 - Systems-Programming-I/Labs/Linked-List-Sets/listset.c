#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "listset.h"

struct listset *listset_new(void) {
    struct listset *set = malloc(sizeof(*set));
    if (set == NULL) return NULL;
    set->head = NULL;
    return set;
}

int listset_lookup(struct listset *set, char *item) {
    if (set == NULL || item == NULL) return 0;
    for (struct listnode *node = set->head; node != NULL; node = node->next)
        if (strcmp(node->str, item) == 0) return 1;
    return 0;
}

void listset_add(struct listset *set, char *item) {
    if (set == NULL || item == NULL || listset_lookup(set, item)) return;
    struct listnode *node = malloc(sizeof(*node));
    if (node == NULL) return;
    node->str = item; /* The caller retains ownership of the string. */
    node->next = set->head;
    set->head = node;
}

void listset_remove(struct listset *set, char *item) {
    if (set == NULL || item == NULL) return;
    struct listnode **link = &set->head;
    while (*link != NULL) {
        if (strcmp((*link)->str, item) == 0) {
            struct listnode *removed = *link;
            *link = removed->next;
            free(removed);
            return;
        }
        link = &(*link)->next;
    }
}

void listset_union(struct listset *dest, struct listset *src1, struct listset *src2) {
    if (dest == NULL) return;
    if (src1 != NULL)
        for (struct listnode *node = src1->head; node != NULL; node = node->next)
            listset_add(dest, node->str);
    if (src2 != NULL)
        for (struct listnode *node = src2->head; node != NULL; node = node->next)
            listset_add(dest, node->str);
}

void listset_intersect(struct listset *dest, struct listset *src1, struct listset *src2) {
    if (dest == NULL || src1 == NULL || src2 == NULL) return;
    for (struct listnode *node = src1->head; node != NULL; node = node->next)
        if (listset_lookup(src2, node->str)) listset_add(dest, node->str);
}

int listset_cardinality(struct listset *set) {
    if (set == NULL) return 0;
    int count = 0;
    for (struct listnode *node = set->head; node != NULL; node = node->next) ++count;
    return count;
}

void listset_print(struct listset *set) {
    if (set != NULL)
        for (struct listnode *node = set->head; node != NULL; node = node->next)
            printf("%s, ", node->str);
    putchar('\n');
}
