#include <stdio.h>
#include <stdlib.h>

extern FILE *yyin;
extern int yyparse();
extern void init_lexer();

/* Mensagens exigidas pela especificacao da M2 (saida padrao).
   Detalhes do erro (linha, token) vao para a saida de erro (stderr). */
#define MSG_OK   "sem erros sintaticos"
#define MSG_ERRO "erro(s) sintático(s) encontrado(s)"

/* Chamada tambem pelo analisador lexico: erro lexico e reportado
   como erro sintatico. */
void reportar_erro_sintatico(void) {
    printf("%s\n", MSG_ERRO);
    fflush(stdout);
}

/* Uso: ./divalang [arquivo]   (sem argumento, le da entrada padrao) */
int main(int argc, char **argv) {
    FILE *arquivo = stdin;

    if (argc > 1) {
        arquivo = fopen(argv[1], "r");
        if (!arquivo) {
            perror("Erro ao abrir o arquivo");
            return 2;
        }
    }

    yyin = arquivo;
    init_lexer();

    int resultado = yyparse();

    if (resultado == 0)
        printf("%s\n", MSG_OK);
    else
        reportar_erro_sintatico();

    if (arquivo != stdin)
        fclose(arquivo);
    return resultado == 0 ? 0 : 1;
}
