/* 1. SEÇÃO DE DEFINIÇÕES */
%option noyywrap

%{
#include <stdio.h>
%}

/* 2. SEÇÃO DE REGRAS */
%%

"if"                    { printf("IF\n"); }
"else"                  { printf("ELSE\n"); }
"while"                 { printf("WHILE\n"); }
"return"                { printf("RETURN\n"); }

[a-zA-Z_][a-zA-Z0-9_]*  { printf("ID %s\n", yytext); }

[0-9]+(\.[0-9]+)?       { printf("NUMBER %s\n", yytext); }

"//".*                  { /* Descarta comentarios de linha (nao faz nada) */ }

[ \t\n]+                { /* Ignora espaços, tabulações e quebras de linha */ }

.                       { printf("SIMBOLO %s\n", yytext); }


%%
/* 3. SEÇÃO DE CÓDIGO DO USUÁRIO */
int main(int argc, char **argv) {
    /* Lê da entrada padrão até o fim */
    yylex();
    return 0;
}
