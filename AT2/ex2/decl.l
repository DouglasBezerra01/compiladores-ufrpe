%option noyywrap

%{
#include "decl.tab.h"
#include <string.h>
%}

%%

"int"                  { yylval.str = strdup(yytext); return TIPO; }
"double"               { yylval.str = strdup(yytext); return TIPO; }
"char"                 { yylval.str = strdup(yytext); return TIPO; }

[a-zA-Z_][a-zA-Z0-9_]* { yylval.str = strdup(yytext); return ID; }

[ \t\n]+               { /* Ignora espaços e quebras de linha */ }

";"                    { return ';'; }
","                    { return ','; }

.                      { /* Ignora outros caracteres */ }

%%