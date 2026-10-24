#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>

// include the header files with the declarations of listset
#include "listset.h"

// create a new, empty linked list set
struct listset * listset_new() {
struct listset * new_listset = malloc(sizeof(struct listset));
new_listset -> head = NULL;
return new_listset;
}

/* check to see if an item is in the set
   returns 1 if in the set, 0 if not */
int listset_lookup(struct listset * this, char * item) {
struct listnode * current = this -> head;
 while (current != NULL)
    {
      if (strcmp(current -> str, item) == 0)
      {
        return 1;
      }
      current = current -> next;
    }
    return 0;
}

// add an item, with number 'item' to the set
// has no effect if the item is already in the set.
// New items that are not already in the set should
// be added to the start of the list
void listset_add(struct listset * this, char * item) {
if (listset_lookup(this,item) == 0)
{
  struct listnode * new_node = malloc(sizeof(struct listnode));
  new_node -> next = this -> head;
  new_node -> str  = item;
  this -> head = new_node;
  //new_node -> next = this -> head;
}
}

// remove an item with number 'item' from the set
void listset_remove(struct listset * this, char * item) {
  struct listnode **cursor = &this->head;
  while (*cursor != NULL) {
    if (strcmp((*cursor)->str, item) == 0) {
      struct listnode *removed = *cursor;
      *cursor = removed->next;
      free(removed);
      return;
    }
    cursor = &(*cursor)->next;
  }
}

void listset_union(struct listset *dest, struct listset *src1, struct listset *src2) {
  for (struct listnode *p = src1->head; p; p = p->next) listset_add(dest, p->str);
  for (struct listnode *p = src2->head; p; p = p->next) listset_add(dest, p->str);
}

void listset_intersect(struct listset *dest, struct listset *src1, struct listset *src2) {
  for (struct listnode *p = src1->head; p; p = p->next)
    if (listset_lookup(src2, p->str)) listset_add(dest, p->str);
}

// return the number of items in the listset
int listset_cardinality(struct listset * this) {
struct listnode * tmp = this -> head;
int count = 0;
while (tmp != NULL)
{
  tmp = tmp -> next;
  count++;
}
return count;
}

// print the elements of the list set
void listset_print(struct listset * this) {
  struct listnode * p;

  for ( p = this->head; p != NULL; p = p->next ) {
    printf("%s, ", p->str);
  }
  printf("\n");
}
