# M2 - Análise Sintática sem  AST

Implementar um analisador sintático com Bison para a linguagem de programação de sua equipe.

## Instruções para Configuração do Repositório da Equipe

- [Leia com atenção!](./instructions.md)

---

## Descrição Geral

O analisador sintático lê um programa em sua linguagem e mostra, na saída padrão:
- "sem erros sintaticos"

ou:

- "erro(s) sintático(s) encontrado(s)".
Se houver erro léxico, ele será reportado como erro sintático.


### Testes

Os arquivos de teste devem ser texto simples e 
devem ter extensão '.in'; 
os arquivos com a saída esperada (oráculo) devem ter extensão '.ora', com apenas uma mensagem (veracima).  

- Definir uma função main() que chama a função yyparse().

### Testes

Colocar testes em uma pasta \tests.

### Entrega

A entrega do deve ser feita apenas via GitHub,
com o código fonte de sua implementação e arquivos indicados a seguir.

Arquivos:
- ./README.md, com nomes dos membros da equipe (primeiras linhas, como comentário e orientações para compilar, executar e testar seu código.
- ./makefile, com opções 'compile' e 'test'
- ./<arquivos com código fonte>
- Pasta ./'tests', contendo seus testes I/O.

