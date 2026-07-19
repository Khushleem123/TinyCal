%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

extern int yylex();
extern int yyparse();
extern FILE* yyin;
void yyerror(const char *s);

%}

%union {
    double dval;
}

%token <dval> NUMBER
%token PLUS MINUS MULT DIV LPAREN RPAREN

%type <dval> expr

%left PLUS MINUS
%left MULT DIV
%right UMINUS

%%

input:
    | input line
    ;

line:
    '\n'
    | expr '\n' { printf("Result: %g\n", $1); }
    | error '\n' { yyerrok; }
    ;

expr:
      NUMBER                { $$ = $1; }
    | expr PLUS expr        { $$ = $1 + $3; }
    | expr MINUS expr       { $$ = $1 - $3; }
    | expr MULT expr        { $$ = $1 * $3; }
    | expr DIV expr         { if ($3 == 0) yyerror("Division by zero"); else $$ = $1 / $3; }
    | LPAREN expr RPAREN    { $$ = $2; }
    | MINUS expr %prec UMINUS { $$ = -$2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Cannot open file");
            return 1;
        }
    }
    yyparse();
    return 0;
}
