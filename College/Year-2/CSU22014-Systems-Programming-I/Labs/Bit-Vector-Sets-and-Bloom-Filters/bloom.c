#include "bloom.h"
#include <stdlib.h>
#include <stdint.h>
#include <limits.h>

const int BLOOM_HASH1 = 17;
const int BLOOM_HASH2 = 29;

// compute a hash of a string using a seed value, where the result
// falls between zero and range-1
int hash_string(char *string, int seed, int range)
{
  uint32_t hash = 0;
  for (int i = 0; string[i] != '\0'; i++) {
    hash = hash * (uint32_t)seed + (unsigned char)string[i];
  }
  // Preserve the coursework's 32-bit signed hashing and absolute-value mapping
  // without signed integer overflow or undefined negation of INT_MIN.
  int64_t signed_hash = (hash <= INT32_MAX) ? (int64_t)hash : (int64_t)hash - UINT64_C(4294967296);
  uint64_t magnitude = signed_hash < 0 ? (uint64_t)(-signed_hash) : (uint64_t)signed_hash;
  return (int)(magnitude % (uint32_t)range);
}

// create a new, empty Bloom filter of 'size' items
struct bloom * bloom_new(int size) {
  struct bloom * this = malloc(sizeof(struct bloom));
  this -> bitset = bitset_new(size);
  this -> size = size;
  return this;

}

// check to see if a string is in the set
int bloom_lookup(struct bloom * this, char * item) {
  return bitset_lookup(this->bitset, hash_string(item, BLOOM_HASH1, this->size)) &&
         bitset_lookup(this->bitset, hash_string(item, BLOOM_HASH2, this->size));
}

// add a string to the set
// has no effect if the item is already in the set
void bloom_add(struct bloom * this, char * item) {
  bitset_add(this -> bitset, hash_string(item, BLOOM_HASH1, this -> size));
  bitset_add(this -> bitset, hash_string(item, BLOOM_HASH2, this -> size));
  }

// place the union of src1 and src2 into dest
void bloom_union(struct bloom * dest, struct bloom * src1,
    struct bloom * src2) {
      bitset_union(dest -> bitset, src1 -> bitset, src2 -> bitset);
}

// place the intersection of src1 and src2 into dest
void bloom_intersect(struct bloom * dest, struct bloom * src1,
    struct bloom * src2) {
      bitset_intersect(dest -> bitset, src1 -> bitset, src2 -> bitset);
}
