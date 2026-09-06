%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern FILE* yyin;
void yyerror(const char *s);
%}

%token STRING NUMERO TRUE_KW FALSE_KW NULL_KW ERRO

%%

arquivo: valor
       ;

valor: STRING
     | NUMERO
     | TRUE_KW
     | FALSE_KW
     | NULL_KW
     | objeto
     | array
     ;

objeto: '{' '}'
      | '{' pares '}'
      ;

pares: par
     | pares ',' par
     ;

par: STRING ':' valor
   ;

array: '[' ']'
     | '[' valores ']'
     ;

valores: valor
       | valores ',' valor
       ;

%%

void yyerror(const char *s) {
    printf("JSON COM ERRO\n");
    exit(1);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            printf("JSON COM ERRO\n");
            return 1;
        }
    }
    
    if (yyparse() == 0) {
        printf("JSON OK\n");
    }
    
    if (yyin) {
        fclose(yyin);
    }
    
    return 0;
}