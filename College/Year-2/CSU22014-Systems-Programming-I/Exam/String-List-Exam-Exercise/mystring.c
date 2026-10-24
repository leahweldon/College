//   mystring.c
//   David Gregg
//   December 2022

#include <stdio.h>
#include <assert.h>
#include <stdlib.h>
#include "mystring.h"


// (a) create a new empty list string
struct mystring * new_empty_mystring() {
   // Allocate memory for a new mystring struct
  struct mystring *string = malloc(sizeof(struct mystring));
  // Set the head field to NULL
  string->head = NULL;
  return string;
}

// (b) create a new list string with the same contents as a normal
// NULL-terminated C string
struct mystring * new_array2mystring(char * text) {
struct mystring *str = malloc(sizeof(struct mystring));
  //Set head to NULL
  str->head = NULL;
  //Creating a linked list of nodes with the characters of the string
  struct ls_node *current_node = NULL;
  for(size_t i = 0; text[i] != '\0'; i++)
  {
	struct ls_node *node = malloc(sizeof(struct ls_node));
  //Set character field to our current character
  node->c = text[i];
  //Set next node to NULL
  node->next = NULL;

  if(current_node){
	current_node->next = node;
  }
  else{
	str->head = node;
  }
  current_node = node;
  }
  return str;
}

// (c) create a new mystring that is a copy of str
struct mystring * mystring_copy(struct mystring * str) {
  // Create a new mystring struct to store the copy of the string
  struct mystring * copy = malloc(sizeof(struct mystring));
  // Set the head of the new string to NULL 
  copy->head = NULL;
  // Create a pointer to iterate over the original string
  struct ls_node * current = str->head;
  // Create a pointer to build the new string
  struct ls_node * new_current = NULL;
  while (current != NULL) {
    // Allocate memory for the new node and copy the character
    struct ls_node * new_node = malloc(sizeof(struct ls_node));
    new_node->c = current->c;
    // Set the next pointer of the new node to NULL
    new_node->next = NULL;
    if (copy->head == NULL) {
      copy->head = new_node;
    } else {
      new_current->next = new_node;
	}
    // Update the pointer to the current node in the new string
    new_current = new_node;
    // Move to the next node in the original string
    current = current->next;
  }
  return copy;
}

// (d) create a new mystring that is the concatenation of two
// mystrings
struct mystring * mystring_concatenate(struct mystring * str1,
                                       struct mystring * str2) {
  struct mystring *result = mystring_copy(str1);
  if (result == NULL) return NULL;
  struct ls_node **tail = &result->head;
  while (*tail != NULL) tail = &(*tail)->next;
  for (struct ls_node *node = str2->head; node != NULL; node = node->next) {
    *tail = malloc(sizeof(struct ls_node));
    if (*tail == NULL) { mystring_free(result); return NULL; }
    (*tail)->c = node->c;
    (*tail)->next = NULL;
    tail = &(*tail)->next;
  }
  return result;
}

// (e) create a new mystring containing the same characters as str,
// but in reverse order
struct mystring * mystring_reverse(struct mystring * str) {
  struct mystring *reversed_string = malloc(sizeof(struct mystring));
  reversed_string->head = NULL;
  // Iterate over the nodes in str in reverse order
  struct ls_node *node = str->head;
  while (node != NULL) {
    // Create a new node to store the character from the current node in str
    struct ls_node *new_node = malloc(sizeof(struct ls_node));
    new_node->c = node->c;
    // Add the new node to the beginning of the reversed string
    new_node->next = reversed_string->head;
    reversed_string->head = new_node;
    // Move to the next node in str
    node = node->next;
  }
  return reversed_string;
}

// is there a match starting at this point in the text
int match_substring(struct ls_node * text, struct ls_node * str) {
  struct ls_node * curr_text = text;
  struct ls_node * curr_str = str;
  // Check if the characters in the text starting at the current position match
  // the characters in the search string
  while (curr_str != NULL) {
    if (curr_text == NULL || curr_text->c != curr_str->c) {
      return 0;
    }
    curr_text = curr_text->next;
    curr_str = curr_str->next;
  }
  // If we reached the end of the search string, it means we found a match
  return 1;
}

// (f) return 1 if str is a substring of text; 0 otherwise
int mystring_substring(struct mystring * text, struct mystring * str) {
  struct ls_node * text_node = text->head;
  struct ls_node * str_node = str->head;
  while (text_node != NULL) {
    struct ls_node * current_text_node = text_node;
    struct ls_node * current_str_node = str_node;
    while (current_str_node != NULL) {
      if (current_text_node == NULL || current_text_node->c != current_str_node->c) {
        break;
      }
      current_text_node = current_text_node->next;
      current_str_node = current_str_node->next;
    }
	// If we reached the end we found a match
    if (current_str_node == NULL) {
      return 1;
    }
    //Getting the next character in the text string
    text_node = text_node->next;
  }
  //No match found
  return 0;
}

 //(g) free the memory used by the mystring
void mystring_free(struct mystring * str) {
  if (str == NULL) return;
  struct ls_node *current = str->head;
  while (current != NULL) {
    struct ls_node *next = current->next;
    free(current);
    current = next;
  }
  free(str);
}
