#include "bloom.h"
#include <assert.h>
extern int hash_string(char *, int, int);
int main(void) {
 struct bloom *b = bloom_new(256);
 char *word = "example";
 int h1=hash_string(word,BLOOM_HASH1,b->size);
 int h2=hash_string(word,BLOOM_HASH2,b->size);
 if (h1 == h2) return 0;
 bitset_add(b->bitset,h1);
 assert(!bloom_lookup(b,word));
 bloom_add(b,word);
 assert(bloom_lookup(b,word));
 return 0;
}
