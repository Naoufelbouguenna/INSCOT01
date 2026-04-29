# Projet INSCOT01 - Correction Bug Assurance

Ce projet contient la correction d'un bug de calcul dans un batch d'assurance IBM z/OS.

## Contexte
Le programme `INSCOT00` calcule incorrectement les taxes sur les primes d'assurance en raison d'une logique conditionnelle hardcodée (seulement 2 tranches d'âge au lieu de 4).

## Structure du projet
- `src/` : Code COBOL source (INSCOT00.buggy / INSCOT01.fixed)
- `copybooks/` : Définitions de données (COTBASE, BAREME)
- `jcl/` : Scripts d'exécution z/OS
- `data/` : Fichiers de test (Input / Expected Output)
- `docs/` : Documentation technique

## Exécution
1. Compiler les programmes COBOL sur z/OS.
2. Soumettre le job JCL `INSCOT01.jcl`.
3. Comparer la sortie avec `data/EXPECTED.txt`.
