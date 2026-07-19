%{
#include "tinycalc.tab.h"
#include <stdlib.h>
%}

%%
[0-9]+\.[0-9]+  { yylval.dval = atof(yytext); return NUMBER; }
[0-9]+          { yylval.dval = atof(yytext); return NUMBER; }
"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return MULT; }
"/"             { return DIV; }
"("             { return LPAREN; }
")"             { return RPAREN; }
[ \t\n]         ; 
.               { return yytext[0]; }
%%

int yywrap(void) { return 1; }
