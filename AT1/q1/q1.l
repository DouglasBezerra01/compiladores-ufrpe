/* 1. SEÇÃO DE DEFINIÇÕES */
%option noyywrap

%{
int linhas = 0;
int palavras = 0;
int caracteres = 0;
int inteiros = 0;
int floats = 0;
int pontuacoes = 0;
%}

/* 2. SEÇÃO DE REGRAS */
%%
[0-9]+\.[0-9]+  { floats++; caracteres += yyleng; }
[0-9]+          { inteiros++; caracteres += yyleng; }
[.,;:!?]        { pontuacoes++; caracteres += yyleng; }
[a-zA-Z]+       { palavras++; caracteres += yyleng; }
\n              { linhas++; caracteres++; }
.               { caracteres++; }

%%
/* 3. SEÇÃO DE CÓDIGO DO USUÁRIO */
int main(int argc, char **argv) {
    /* Lê da entrada padrão até o fim */
    yylex();
    
    /* Imprime o relatório final */
    printf("linhas: %d\n", linhas);
    printf("palavras: %d\n", palavras);
    printf("caracteres: %d\n", caracteres);
    printf("inteiros: %d\n", inteiros);
    printf("floats: %d\n", floats);
    printf("pontuacoes: %d\n", pontuacoes);
    
    return 0;
}
