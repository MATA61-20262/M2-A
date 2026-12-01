CC = gcc
FLEX = flex
BISON = bison
CFLAGS = -Wall -g

TARGET = divalang
EXEMPLO = tests/validos/exemplo_enxuto.in

.PHONY: all compile test exemplo clean

all: compile

# Gera o analisador lexico (Flex) e sintatico (Bison) e compila o executavel
compile: $(TARGET)

$(TARGET): parser.tab.c lex.yy.c main.c
	$(CC) $(CFLAGS) -o $(TARGET) parser.tab.c lex.yy.c main.c

parser.tab.c parser.tab.h: parser.y
	$(BISON) -d parser.y

lex.yy.c: lexer.l parser.tab.h
	$(FLEX) lexer.l

# Roda todos os testes de tests/: compara a saida de cada .in com o seu .ora
test: compile
	sh tests/rodar_testes.sh ./$(TARGET)

# Roda apenas o programa de exemplo
exemplo: compile
	./$(TARGET) $(EXEMPLO)

clean:
	rm -f $(TARGET) parser.tab.c parser.tab.h lex.yy.c
