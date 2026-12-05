# lilpy

**lilpy (Little Python)** é uma pequena linguagem de programação desenvolvida em C
com Flex e Bison, como parte do Trabalho Prático III de Compiladores.

## Funcionalidades

- Variáveis e atribuições
- Operações aritméticas
- Comparações
- Condicional `if`
- Funções `sqrt()` e `pow()`
- Comando `print` com múltiplos argumentos

## Requisitos

No Ubuntu/Debian, instale:

```bash
sudo apt update
sudo apt install build-essential flex bison
```

## Compilação

Na raiz do projeto, execute:

```bash
make
```

O Makefile deve gerar o executável `lilpy`.

## Execução

Para executar um arquivo usando a entrada padrão:

```bash
./lilpy < examples/basico.lpy
```

Também é possível iniciar o interpretador interativamente:

```bash
./lilpy
```

## Exemplos

Os programas de demonstração estão na pasta [`exemplos/`](examples/):

- `basico.lpy` — operações e impressão
- `variaveis.lpy` — criação, atualização e utilização de variáveis
- `condicionais.lpy` — atribuições e impressões condicionais
- `matematicas.lpy` — `sqrt()` e `pow()`
- `completo.lpy` — combinação das funcionalidades

## Estrutura

```text
lilpy/
├── examples/
│   ├── basico.lpy
│   ├── variaveis.lpy
│   ├── condicionais.lpy
│   ├── matematicas.lpy
│   └── completo.lpy
├── src/
│   ├── lexer.l
│   └── parser.y
├── Makefile
└── README.md
```

## Escopo

A lilpy foi desenvolvida para atender aos requisitos do trabalho. Não possui,
nesta versão, estruturas de repetição (`while` e `for`), `else`, `else if`
ou classes.
