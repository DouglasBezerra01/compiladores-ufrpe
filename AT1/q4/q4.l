/* 1. SEÇÃO DE DEFINIÇÕES */
%option noyywrap

%{
#include <stdio.h>
#include <stdlib.h>
%}

/* 2. SEÇÃO DE REGRAS */
%%

"if"                    { printf("IF\n"); }
"else"                  { printf("ELSE\n"); }
"while"                 { printf("WHILE\n"); }
"return"                { printf("RETURN\n"); }

[a-zA-Z_][a-zA-Z0-9_]*  { printf("ID %s\n", yytext); }

[0-9]+(\.[0-9]+)?       { printf("NUMBER %s\n", yytext); }

"//".*                  { /* Descarta comentarios de linha */ }

[ \t\n]+                { /* Ignora espaços, tabulações e quebras de linha */ }

.                       { printf("SIMBOLO %s\n", yytext); }


%%
/* 3. SEÇÃO DE CÓDIGO DO USUÁRIO */
int main(int argc, char **argv) {
    /* (b) Verifica se o argumento foi passado na linha de comando */
    if (argc < 2) {
        printf("Erro: Nenhum arquivo de entrada fornecido.\n");
        printf("Uso: ./programa <nome_do_arquivo>\n");
        return 1; /* Retorna código diferente de zero */
    }

    /* (a) Abre o arquivo e redireciona yyin */
    yyin = fopen(argv[1], "r");
    
    /* (b) Verifica se o arquivo existe e pôde ser aberto */
    if (!yyin) {
        printf("Erro: Nao foi possivel abrir o arquivo '%s'.\n", argv[1]);
        return 1; /* Retorna código diferente de zero */
    }

    /* Chama o analisador léxico para ler do arquivo apontado por yyin */
    yylex();

    /* Boa prática: fechar o arquivo após o uso */
    fclose(yyin);

    return 0;
}
