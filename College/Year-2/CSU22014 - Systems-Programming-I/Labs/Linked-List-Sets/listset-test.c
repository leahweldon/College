#include <assert.h>
#include <stdlib.h>
#include "listset.h"

static void cleanup(struct listset *set) {
    while (set->head != NULL) {
        struct listnode *node = set->head;
        set->head = node->next;
        free(node);
    }
    free(set);
}

int main(void) {
    struct listset *a = listset_new(), *b = listset_new();
    struct listset *u = listset_new(), *i = listset_new();
    assert(a && b && u && i);
    listset_remove(a, "missing");
    assert(listset_cardinality(a) == 0);
    listset_add(a, "alpha"); listset_add(a, "beta"); listset_add(a, "alpha");
    assert(listset_cardinality(a) == 2);
    listset_remove(a, "absent");
    assert(listset_cardinality(a) == 2);
    listset_remove(a, "alpha");
    assert(!listset_lookup(a, "alpha") && listset_lookup(a, "beta"));
    listset_add(a, "alpha");
    listset_add(b, "alpha"); listset_add(b, "gamma");
    listset_union(u, a, b);
    assert(listset_cardinality(u) == 3);
    listset_intersect(i, a, b);
    assert(listset_cardinality(i) == 1 && listset_lookup(i, "alpha"));
    listset_remove(a, "beta"); listset_remove(a, "alpha");
    assert(listset_cardinality(a) == 0);
    cleanup(a);cleanup(b);cleanup(u);cleanup(i);
    return 0;
}
