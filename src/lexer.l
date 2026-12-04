%option noyywrap

%{
#include "parser.tab.h"
#include <stdlib.h>
%}

%%

[0-9]+(\.[0-9]+)? {
    yylval.numero = atof(yytext);
    return NUM;
}

[ \t]+

\n { return '\n'; }

"+" { return '+'; }
"-" { return '-'; }
"*" { return '*'; }
"/" { return '/'; }
"(" { return '('; }
")" { return ')'; }

. {
    printf("Caractere inválido: %s\n", yytext);
}

%%

