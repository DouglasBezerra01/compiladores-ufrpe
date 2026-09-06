%option noyywrap
%{
#include "valida.tab.h"
%}

%%

[ \t\n\r]+                   { /* Espacos, tabs e quebras de linha */ }

"true"                       { return TRUE_KW; }
"false"                      { return FALSE_KW; }
"null"                       { return NULL_KW; }

\"[^\"\n]*\"                 { return STRING; }

-?(0|[1-9][0-9]*)(\.[0-9]+)? { return NUMERO; }

"{"                          { return '{'; }
"}"                          { return '}'; }
"["                          { return '['; }
"]"                          { return ']'; }
":"                          { return ':'; }
","                          { return ','; }

.                            { return ERRO; }

%%