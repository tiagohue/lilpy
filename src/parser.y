%{
#include <stdio.h>

int yylex(void);
void yyerror(const char *s);
%}

%define api.value.type { union YYSTYPE}
%code requires {
    union YYSTYPE {
        double numero;
    };
}

%token <numero> NUM

%left '+' '-'
%left '*' '/'

%type <numero> expressao

%%

programa:
    // vazio
    | programa expressao '\n' {
        printf("Resultado: %g\n", $2);
    }
    ;

expressao:
      NUM {
          $$ = $1;
      }
    | expressao '+' expressao {
          $$ = $1 + $3;
      }
    | expressao '-' expressao {
          $$ = $1 - $3;
      }
    | expressao '*' expressao {
          $$ = $1 * $3;
      }
    | expressao '/' expressao {
          if ($3 == 0) {
              yyerror("Divisao por zero");
              YYERROR;
          }
          $$ = $1 / $3;
      }
    | '(' expressao ')' {
          $$ = $2;
      }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro: %s\n", s);
}

int main(void) {
    printf("TP3\n");
    printf("Digite uma expressao por linha:\n");

    return yyparse();
}