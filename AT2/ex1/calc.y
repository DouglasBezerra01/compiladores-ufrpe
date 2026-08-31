%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

void yyerror(const char *s);
int yylex(void);

/* Estrutura para armazenar as variáveis */
struct Var {
    char *nome;
    double valor;
};

struct Var vars[100];
int var_count = 0;

/* Funções para buscar e salvar variáveis */
void set_var(char *nome, double valor) {
    for (int i = 0; i < var_count; i++) {
        if (strcmp(vars[i].nome, nome) == 0) {
            vars[i].valor = valor; /* Sobrescreve o valor se já existir */
            return;
        }
    }
    vars[var_count].nome = strdup(nome);
    vars[var_count].valor = valor;
    var_count++;
}

double get_var(char *nome) {
    for (int i = 0; i < var_count; i++) {
        if (strcmp(vars[i].nome, nome) == 0) {
            return vars[i].valor;
        }
    }
    return 0.0;
}

void print_vars() {
    for (int i = 0; i < var_count; i++) {
        printf("%s >>> %g\n", vars[i].nome, vars[i].valor);
    }
}
%}

/* O valor semântico agora tem dois tipos */
%union {
    double val;
    char *str;
}

%token <val> NUM
%token <str> ID
%token PRINT_VAR ATRIB POTENCIA EOL

%type <val> exp

/* Precedência dos operadores: do mais fraco para o mais forte */
%left '+' '-'
%left '*' '/'
%right POTENCIA
%precedence UMINUS

%%

input:
    /* vazio */
    | input line
    ;

line:
    EOL
    | exp EOL { printf("=%g\n", $1); }
    | ID ATRIB exp EOL { set_var($1, $3); free($1); }
    | PRINT_VAR EOL { print_vars(); }
    ;

exp:
    NUM { $$ = $1; }
    | ID { $$ = get_var($1); free($1); }
    | exp '+' exp { $$ = $1 + $3; }
    | exp '-' exp { $$ = $1 - $3; }
    | exp '*' exp { $$ = $1 * $3; }
    | exp '/' exp { $$ = $1 / $3; }
    | exp POTENCIA exp { $$ = pow($1, $3); }
    | '-' exp %prec UMINUS { $$ = -$2; }
    | '(' exp ')' { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro: %s\n", s);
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
    return 0;
}