#!/bin/sh
# Suite de testes do analisador sintatico DivaLang.
#
# Uso: sh tests/rodar_testes.sh [caminho/do/divalang]
#
# Cada caso e um par de arquivos:
#   <nome>.in    programa DivaLang de entrada
#   <nome>.ora   oraculo: a saida padrao esperada, com uma unica mensagem
#                ("sem erros sintaticos" ou "erro(s) sintático(s) encontrado(s)")
#
# O teste passa se a saida padrao do analisador for igual ao .ora.
# Opcionalmente, o .in pode ter uma linha "# ESPERADO: <trecho>"; nesse caso
# a mensagem detalhada (stderr) tambem precisa conter esse trecho, o que
# confere a linha e o motivo do erro.
#
# Cada caso roda duas vezes: com o arquivo original (LF) e com uma copia
# convertida para finais de linha CRLF (Windows).

BIN=${1:-./divalang}
DIR=$(dirname "$0")

if [ ! -x "$BIN" ]; then
    echo "Executavel '$BIN' nao encontrado. Rode 'make compile' antes." >&2
    exit 2
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM

total=0
falhas=0

# verifica <entrada> <oraculo> <trecho_stderr>
verifica() {
    "$BIN" "$1" >"$TMP/out" 2>"$TMP/err" </dev/null
    cmp -s "$TMP/out" "$2" || return 1
    [ -z "$3" ] || grep -qF -- "$3" "$TMP/err"
}

testa() {
    entrada=$1
    nome=${entrada#"$DIR"/}
    oraculo=${entrada%.in}.ora

    if [ ! -f "$oraculo" ]; then
        total=$((total + 1)); falhas=$((falhas + 1))
        echo "FALHA  $nome: falta o oraculo $(basename "$oraculo")"
        return
    fi

    detalhe=$(sed -n 's/^# ESPERADO: //p' "$entrada" | head -n 1 | tr -d '\r')

    # Copia com CRLF: troca cada \n por \r\n (sed -z le o arquivo inteiro)
    crlf="$TMP/crlf.in"
    sed -z 's/\n/\r\n/g' "$entrada" > "$crlf"

    for modo in LF CRLF; do
        total=$((total + 1))
        if [ "$modo" = LF ]; then alvo=$entrada; else alvo=$crlf; fi

        if verifica "$alvo" "$oraculo" "$detalhe"; then
            echo "ok     $nome ($modo)"
        else
            falhas=$((falhas + 1))
            echo "FALHA  $nome ($modo)"
            echo "         esperado: $(cat "$oraculo")${detalhe:+  [stderr contendo \"$detalhe\"]}"
            echo "         obtido:   $(cat "$TMP/out")  [stderr: $(head -n 1 "$TMP/err")]"
        fi
    done
}

for entrada in $(find "$DIR" -name '*.in' | sort); do
    testa "$entrada"
done

echo
echo "$((total - falhas))/$total verificacoes passaram ($((total / 2)) casos x LF/CRLF)."
[ "$falhas" -eq 0 ]
