%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_VARIAVEIS 100

int yylex(void);
void yyerror(const char *s);

typedef struct {
    char nome[50];
    double valor;
} Variavel;

Variavel tabela[MAX_VARIAVEIS];
int quant_variaveis = 0;

void definir_variavel(const char *nome, double valor) {
    // procura
    for (int i = 0; i < quant_variaveis; i++) {
        if (strcmp(tabela[i].nome, nome) == 0) {
            tabela[i].valor = valor;
            return;
        }
    }

    // chegou no limite?
    if(quant_variaveis >= MAX_VARIAVEIS) {
        fprintf(stderr, "Erro: limite de variaveis atingido.\n");
        exit(EXIT_FAILURE);
    }

    // salva
    strcpy(tabela[quantidade_variaveis].nome, nome);
    tabela[quantidade_variaveis].valor = valor;
    quantidade_variaveis++;
}

int obter_variavel(const char *nome, double *valor) {
    for (int i = 0; i < quantidade_variaveis; i++) {
        if (strcmp(tabela[i].nome, nome) == 0) {
            *valor = tabela[i].valor;
            return 1;
        }
    }
    return 0;
}
%}

%union {
    double numero;
    char *nome;
}

%token <numero> NUM
%token <nome> ID

%left '+' '-'
%left '*' '/'

%type <numero> expressao

%%

programa:
    %empty
    | programa linha
    ;

linha:
    '\n'
    | espressao '\n' {
        printf("Resultado: %g\n", $1);
    }
    | ID '=' espressao '\n' {
        definir_variavel($1, $3);
        free($1);
    }
    ;

expressao:
    NUM {
        $$ = $1;
    }
    | ID {
        double valor;

        if(!obter_variavel($1, &valor)) {
            fprintf(stderr, "Erro: variavel '%s' nao definida.\n", $1);
            free($1);
            YYERROR;
        }

        $$ = valor;
        free($1);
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
    printf("Linguagem TP III\n");
    printf("Digite uma instrucao por linha:\n");

    return yyparse();
}