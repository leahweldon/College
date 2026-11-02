%option noyywrap
%{
#include "ex2.tab.h"
%}

%%
"+"     { return ADD; }
"-"     { return SUB; }
"*"     { return MUL; }
"/"     { return DIV; }
"["     { return OPEN_PAREN; }
"]"     { return CLOSE_PAREN; }
"//"    { /* Ignore the rest of the line */ }
[0-9]+  { yylval = atoi(yytext); return NUM; }
[ \t]+  { /* Ignore white space */ }
\n      { return EOL; }
.       { printf("syntax error\n"); exit(0); }
%%
