
CC = gcc

all:
	bison -d -o src/parser.tab.c src/parser.y
	flex -o src/lex.yy.c src/lexer.l
	$(CC) -o lilpy src/parser.tab.c src/lex.yy.c -lm

clean:
	rm -f lilpy src/parser.tab.c src/parser.tab.h src/lex.yy.c
