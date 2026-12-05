%option noyywrap

%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%

"if" { return IF; }
"sqrt" { return SQRT; }
"pow"  { return POW; }

[0-9]+(\.[0-9]+)? {
    yylval.numero = atof(yytext);
    return NUM;
}

[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.nome = strdup(yytext);
    return ID;
}

[ \t]+

\n { return '\n'; }

">=" { return MAIOR_IGUAL; }
"<=" { return MENOR_IGUAL; }
"==" { return IGUAL; }
"!=" { return DIFERENTE; }

">"  { return '>'; }
"<"  { return '<'; }

"+" { return '+'; }
"-" { return '-'; }
"*" { return '*'; }
"/" { return '/'; }
"=" { return '='; }
"(" { return '('; }
")" { return ')'; }

"," { return ','; }

. {
    printf("Caractere inválido: %s\n", yytext);
}

%%

