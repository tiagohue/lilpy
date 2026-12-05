%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#define MAX_VARIAVEIS 100

int yylex(void);
void yyerror(const char *s);

typedef struct {
    char nome[50];
    double valor;
} Variavel;

Variavel tabela[MAX_VARIAVEIS];
int quant_variaveis = 0;
int executar_instrucao = 1;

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
    strcpy(tabela[quant_variaveis].nome, nome);
    tabela[quant_variaveis].valor = valor;
    quant_variaveis++;
}

int obter_variavel(const char *nome, double *valor) {
    for (int i = 0; i < quant_variaveis; i++) {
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
    char *texto;
}

%token <numero> NUM
%token <nome> ID
%token MAIOR_IGUAL
%token MENOR_IGUAL
%token IGUAL
%token DIFERENTE
%token IF
%token SQRT
%token POW
%token PRINT
%token <texto> STRING

%nonassoc '>' '<' MAIOR_IGUAL MENOR_IGUAL IGUAL DIFERENTE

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
    | expressao '\n' {
        printf("Resultado: %g\n", $1);
    }
    | ID '=' expressao '\n' {
        definir_variavel($1, $3);
        free($1);
    }
    | IF expressao '\n' {
        executar_instrucao = ($2 == 1);
    } instrucao_condicional '\n' {
        executar_instrucao = 1;
    }
    | PRINT argumentos '\n' {
        printf("\n");
    }
    ;

argumentos:
    argumento
    | argumentos ',' {
        if (executar_instrucao) {
            printf(" ");
        }
    } argumento
    ;

argumento:
    STRING {
        if (executar_instrucao) {
            printf("%s", $1);
        }

        free($1);
    }
    | expressao {
        if (executar_instrucao) {
            printf("%g", $1);
        }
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
    | SQRT '(' expressao ')' {
        $$ = sqrt($3);
    }
    | POW '(' expressao ',' expressao ')' {
         $$ = pow($3, $5);
    }
    | '(' expressao ')' {
        $$ = $2;
    }
    | expressao '>' expressao {
        $$ = $1 > $3;
    }
    | expressao '<' expressao {
        $$ = $1 < $3;
    }
    | expressao MAIOR_IGUAL expressao {
        $$ = $1 >= $3;
    }
    | expressao MENOR_IGUAL expressao {
        $$ = $1 <= $3;
    }
    | expressao IGUAL expressao {
        $$ = $1 == $3;
    }
    | expressao DIFERENTE expressao {
        $$ = $1 != $3;
    }
    ;

instrucao_condicional:
    ID '=' expressao {
        if (executar_instrucao) {
            definir_variavel($1, $3);
        }

        free($1);
    }
    | PRINT argumentos {
        if (executar_instrucao) {
            printf("\n");
        }
    }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro: %s\n", s);
}

int main(void) {
    printf("Interpretador TP III - Linguagem LILPY\n");
    printf("Digite uma instrucao por linha:\n");

    return yyparse();
}