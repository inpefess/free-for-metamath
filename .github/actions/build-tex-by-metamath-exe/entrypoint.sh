#!/bin/sh

MODULE=$1
FILENAME=$2
cd $MODULE
TEX_FILE=${FILENAME%.*}.tex
echo "read ${FILENAME}" > commands
echo "open tex ${TEX_FILE}" >> commands
AXIOMS=$(grep '\$a ' *.mm | cut -d : -f 2 | cut -d \$ -f 1 | cut -d - -f 2 \
             | tr -d " " | sort -n)
for AXIOM in $AXIOMS;
do
    echo "show statement ax-${AXIOM} /tex" >> commands
done
THEOREMS=$(grep '\$p ' *.mm | cut -d : -f 2 | cut -d \$ -f 1 | cut -d - -f 2 \
             | tr -d " " | sort -n)
for THEOREM in $THEOREMS;
do
    echo "show statement pr-${THEOREM} /tex" >> commands
    echo "show proof pr-${THEOREM} /lemmon /renumber /tex " >> commands
done
echo "close tex" >> commands
echo "quit" >> commands
cat commands | metamath
rm commands
mkdir -p ./build/tex
rm -f ./build/tex/*
mv ${TEX_FILE} ./build/tex
