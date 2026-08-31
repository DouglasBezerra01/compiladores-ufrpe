%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);
void yyerror(const char *s);

/* Tabela simples para armazenar as variáveis já declaradas */
char *tabela[1000];
int total_vars = 0;
char tipo_atual[50]; /* Guarda o tipo base da linha (ex: int, double) */

/* Função para verificar e adicionar variáveis */
void add_var(char *nome) {
    /* Verifica se já foi declarada */
    for (int i = 0; i < total_vars; i++) {
        if (strcmp(tabela[i], nome) == 0) {
            printf("erro: %s já foi declarada\n", nome);
            return;
        }
    }
    
    /* Se for nova, salva e imprime */
    tabela[total_vars] = strdup(nome);
    total_vars++;
    printf("%s %s\n", tipo_atual, nome);
}
%}

%union {
    char *str;
}

%token <str> TIPO ID
%type <str> dec_list

%%

programa:
    /* vazio */
    | programa linha
    ;

linha:
    TIPO { strcpy(tipo_atual, $1); free($1); } dec_list ';'
    ;

dec_list:
    ID { add_var($1); free($1); }
    | dec_list ',' ID { add_var($3); free($3); }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro de sintaxe\n");
}

int main(int argc, char **argv) {
    extern FILE *yyin;
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror(argv[1]);
            return 1;
        }
    }
    
    yyparse();
    
    /* Imprime o total acumulado ao final, conforme regra do documento */
    printf("+++++ %d variáveis declaradas\n", total_vars);
    
    return 0;
}