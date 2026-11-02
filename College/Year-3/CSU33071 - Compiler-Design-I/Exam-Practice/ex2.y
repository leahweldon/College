%{
#include <stdio.h>
#include <stdlib.h>
int yylex(void);
void yyerror(char *s) {
    printf("%s\n", s);
    exit(0);
}
%}

%token ADD SUB MUL DIV NUM EOL
%token OPEN_PAREN CLOSE_PAREN

%left ADD MUL DIV
%right SUB
%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%
calculation:
    line
    | calculation line
    ;

line:
    expr EOL { printf("%d\n", $1); }
    ;

expr:
    NUM
    | expr ADD expr { $$ = $1 + $3; }
    | expr SUB expr { $$ = $1 - $3; }
    | expr MUL expr { $$ = $1 * $3; }
    | expr DIV expr { if($3 != 0) $$ = $1 / $3; else { yyerror("division by zero"); }}
    | OPEN_PAREN expr CLOSE_PAREN { $$ = $2; }
    | SUB expr %prec LOWER_THAN_ELSE { $$ = -$2; }
    ;

%%
int main() {
    yyparse();
    return 0;
}

