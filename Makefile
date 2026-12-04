
CC = gcc

all:
	bison -d -o src/parser.tab.c src/parser.y
	flex -o src/lex.yy.c src/lexer.l
	$(CC) -o tp3 src/parser.tab.c src/lex.yy.c -lm

clean:
	rm -f tp3 src/parser.tab.c src/parser.tab.h src/lex.yy.c
