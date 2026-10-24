#include "bitset.h"
#include <stdlib.h>

// create a new, empty bit vector set with a universe of 'size' items
struct bitset * bitset_new(int size) {
    struct bitset * result = malloc(sizeof(struct bitset));
    result -> universe_size = size;
    result -> size_in_words = (size + 63) / 64;
    result -> bits = calloc(size, sizeof(uint64_t));
    return result;
}

// get the size of the universe of items that could be stored in the set
int bitset_size(struct bitset * this) {
    return this -> universe_size;
}

// get the number of items that are stored in the set
int bitset_cardinality(struct bitset * this){
    int count = 0;
    int i = 0; 
    while (i < this -> universe_size)
    {
        if(this -> bits[i] == 1ULL)
        {
            count++;
        }
        i++;
    }
    return count;
}

// check to see if an item is in the set
int bitset_lookup(struct bitset * this, int item){
     if(this -> bits[item] == 1ULL)
        {
            return 1;
        }
        return 0;
    }

// add an item, with number 'item' to the set
// has no effect if the item is already in the set
void bitset_add(struct bitset * this, int item) {
    if (this -> bits[item] == 0ULL)
    {
        this -> bits[item] = 1ULL;
    }
}

// remove an item with number 'item' from the set
void bitset_remove(struct bitset * this, int item) {
    if (this -> bits[item] == 1ULL)
    {
        this -> bits[item] = 0ULL;
    }
}

// place the union of src1 and src2 into dest;
// all of src1, src2, and dest must have the same size universe
void bitset_union(struct bitset * dest, struct bitset * src1,
    struct bitset * src2) {
        if( src1 -> universe_size == src2 -> universe_size && src2 -> universe_size == dest -> universe_size)
        {
            int i = 0;
            while (i < src1 -> universe_size) {
                if (src1 -> bits[i] == 1ULL)
                     dest -> bits[i] = 1ULL;
                else if (src2 -> bits[i] == 1ULL)
                     dest -> bits[i] = 1ULL;
                else
                     dest -> bits[i] = 0ULL;
                i++;
            }
        }
}

// place the intersection of src1 and src2 into dest
// all of src1, src2, and dest must have the same size universe
void bitset_intersect(struct bitset * dest, struct bitset * src1,
    struct bitset * src2) {
        if( src1 -> universe_size == src2 -> universe_size && src2 -> universe_size == dest -> universe_size)
        {
            int i = 0;
            while (i < src1 -> universe_size) {
                if (src1 -> bits[i] == 1ULL && src2 -> bits[i] == 1ULL)
                     dest -> bits[i] = 1ULL;
                else
                     dest -> bits[i] = 0ULL;
                i++;
            }
        }
}