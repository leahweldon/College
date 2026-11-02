#!/bin/bash

# Check if no argument is provided
if [ "$1" == "" ]; then
  echo "$0: Please provide a lex file to compile and run"
  exit 1
fi

# Check if the provided file does not end with .l
if [[ ! "$1" =~ \.l$ ]]; then
  echo "$0: $1 is not a lex file with .l extension"
  exit 1
fi

# Display the name of the file
echo "Compiling and running $1"

# Compile the lex file into C code, compile that into an executable, and then run it
lex $1 && gcc lex.yy.c -ll -o ${1%??} && ./${1%??}

