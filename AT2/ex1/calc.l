%option noyywrap

%{
#include "calc.tab.h" /* Arquivo gerado pelo Bison com os tokens */
#include <stdlib.h>
#include <string.h>
%}

%%

"printar_variaveis"    { return PRINT_VAR; }
">>>"                  { return ATRIB; }
"**"                   { return POTENCIA; }

[a-zA-Z_][a-zA-Z0-9_]* { 
    /* Nomes começam com letra ou _ e continuam com letras, dígitos ou _ */
    yylval.str = strdup(yytext); 
    return ID; 
}

[0-9]+(\.[0-9]+)?      { 
    /* Números inteiros ou de ponto flutuante */
    yylval.val = atof(yytext); 
    return NUM; 
}

[ \t]+                 { /* Ignora espaços e tabulações */ }
\n                     { return EOL; }
.                      { return yytext[0]; } /* Retorna +, -, *, /, (, ) diretamente */

%%