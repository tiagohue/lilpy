
CC = gcc

all:
	bison -d -o src/parser.tab.c src/parser.y
	flex -o src/lex.yy.c src/lexer.l
	$(CC) -o interpretador src/parser.tab.c src/lex.yy.c -lm

clean:
	rm -f interpretador src/parser.tab.c src/parser.tab.h src/lex.yy.c
