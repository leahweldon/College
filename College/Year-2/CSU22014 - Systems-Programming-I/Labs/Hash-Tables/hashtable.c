// simple C program that contains a hash table for strings
// David Gregg, November 2020                            

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>
#include <stdint.h>
#include "hashtable.h"


// compute a hash of a string using a seed value, where the result
// falls between zero and range-1
int hash_string(char * string, int range)
{
  int i;
  unsigned int hash = 0;
  const int HASH_SEED = 19;

  // simple loop for mixing the input string
  for ( i = 0; string[i] != '\0'; i++ ) {
    hash = hash * HASH_SEED + (unsigned char)string[i];
  }
  // Reproduce the original exercise's 32-bit signed hash mapping without
  // undefined signed overflow; retained for compatibility with test fixtures.
  int64_t signed_hash = hash <= INT32_MAX ? (int64_t)hash : (int64_t)hash - UINT64_C(4294967296);
  uint64_t magnitude = signed_hash < 0 ? (uint64_t)(-signed_hash) : (uint64_t)signed_hash;
  hash = (unsigned int)(magnitude % (unsigned int)range);

  //printf("str: \'%s\', hash: %d\n", string, hash);
  return hash;
}

// create a new empty hashtable
struct hashtable * hashtable_new(int size)
{
  struct hashtable * hashtable1 = malloc(sizeof(struct hashtable));
  hashtable1 -> size = size;
  hashtable1 -> table= malloc((size_t)size * sizeof(struct listset *));
  for(int i = 0; i < size; i++)
  {
    hashtable1 -> table[i] = listset_new();
  }
  return hashtable1;
}

// add an item to the hashtable
void hashtable_add(struct hashtable * this, char * item)
{
  int i;
  i = hash_string(item,this -> size);
  listset_add(this->table[i],item);
}

// return 1 if item is in hashtable, 0 otherwise
int hashtable_lookup(struct hashtable * this, char * item)
{
  int i = hash_string(item,this -> size);
  return listset_lookup(this->table[i],item);
}

// remove an item from the hash table; if the item is in the table
// multiple times, just remove the first one that we encounter
void hashtable_remove(struct hashtable * this, char * item)
{
  int i = hash_string(item,this -> size);
  listset_remove(this->table[i],item);
}

// print the elements of the hashtable set
void hashtable_print(struct hashtable * this) {
  for (int i = 0; i < this->size; i++ ) {
    listset_print(this->table[i]);
  }
}


int hashtable_cardinality(struct hashtable * this) {
  int total = 0;
  for (int i = 0; i < this->size; ++i) total += listset_cardinality(this->table[i]);
  return total;
}
