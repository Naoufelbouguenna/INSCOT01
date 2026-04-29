# Analyse du Bug : INSCOT01

## Symptôme
Le programme `INSCOT00` génère des montants de taxe incorrects pour les assurés âgés de plus de 30 ans. Tous les âges supérieurs à 30 ans sont taxés au taux de 10%, ignorant les tranches 31-45, 46-60 et 60+.

## Cause Racine
Le code source de `INSCOT00` utilise une logique conditionnelle simple (`IF/ELSE`) qui ne couvre que deux cas :
1. Age <= 30 ans (Taux 5%)
2. Age > 30 ans (Taux 10%)

Cette logique est **hardcodée** et ne correspond pas aux exigences métier qui définissent 4 tranches d'âge distinctes.

## Solution Apportée (INSCOT01)
1.  **Introduction du Copybook `BAREME`** : Centralisation des taux de taxe dans une structure de données (`TABLE`).
2.  **Chargement Dynamique** : Le programme charge les limites d'âge et les taux (simulé ici en dur, mais conçu pour lire un fichier en production).
3.  **Boucle de Recherche** : Utilisation de `PERFORM VARYING` pour parcourir le tableau `BAREME` et trouver le taux correspondant à l'âge de l'assuré.

## Comparaison des Taux

| Tranche d'Age | Taux Correct | Ancienne Logique (INSCOT00) |
| :--- | :--- | :--- |
| 0 - 30 | 5.000% | 5.000% (OK) |
| 31 - 45 | 10.000% | 10.000% (OK mais par défaut) |
| 46 - 60 | 15.000% | **10.000% (BUG)** |
| 60+ | 20.000% | **10.000% (BUG)** |

## Pré-requis pour l'exécution
-   Compiler `INSCOT01.cob` vers `PROD.LOADLIB`.
-   Placer les données d'entrée dans `PROD.BATCH.INSCOT01.INPUT`.
-   Soumettre le JCL `INSCOT01.jcl`.
