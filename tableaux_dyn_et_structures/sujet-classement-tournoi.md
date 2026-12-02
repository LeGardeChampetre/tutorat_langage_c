# Exercice collectif — Classement d’un tournoi

## Situation

Vous devez écrire un programme qui gère les résultats d’un tournoi. Pour chaque joueur, mémorisez son nom, son prénom, son classement Elo et sa performance. Le nombre de joueurs est saisi au lancement : il n’est donc pas connu à la compilation.

Le programme devra saisir les joueurs, afficher leurs informations, calculer la performance moyenne, rechercher un joueur par son nom, puis afficher le classement par performance décroissante.

**Contraintes**
- Utiliser une structure `Player`.
- Stocker les joueurs dans un tableau alloué dynamiquement.
- Découper le programme en fonctions.
- Vérifier les allocations et libérer la mémoire.
- Être compatible C ANSI/C90.
- Les fonctions de traitement ne font pas d’affichage : elles retournent un résultat ou modifient les données. Les `printf` restent dans `main`.

Pour simplifier, noms et prénoms ne contiennent pas d’espace et font au maximum 29 caractères.

## Étape 1 — Comprendre les données

Avant de coder, répondez ensemble :
1. Quelles informations mémoriser pour un joueur ?
2. Quel type C convient à chacune ?
3. Pourquoi une structure est-elle adaptée ?
4. Pourquoi un tableau de taille fixe n’est-il pas idéal ?
5. De quelle information a-t-on besoin pour parcourir le tableau ?

Écrivez la structure `Player`.

## Étape 2 — Préparer le tableau dynamique

Le programme demande le nombre de joueurs, vérifie qu’il est positif, alloue le tableau et vérifie que l’allocation a réussi.

À discuter : que représente exactement la variable qui reçoit le résultat de `malloc` ?

## Étape 3 — Remplir les fiches

Saisissez les informations de chaque joueur dans une boucle. Vous pouvez commencer directement dans `main`.

## Étape 4 — Afficher les joueurs

Écrire :

```c
void displayPlayers(const Player players[], int size);
```

Pourquoi faut-il transmettre aussi `size` à la fonction ?

## Étape 5 — Calculer la moyenne

Écrire :

```c
double averagePerformance(const Player players[], int size);
```

La fonction retourne la moyenne des performances. Décidez ce qu’elle doit retourner si le tableau est invalide ou si `size` vaut zéro.

## Étape 6 — Rechercher un joueur

Écrire :

```c
int findPlayerByName(const Player players[], int size, const char name[]);
```

La fonction retourne l’indice du joueur si elle le trouve, `-1` sinon. Les chaînes ne se comparent pas avec `==` : utilisez une fonction de `<string.h>`.

## Étape 7 — Trier le classement

Écrire :

```c
void sortByPerformance(Player players[], int size);
```

Trier par performance décroissante avec un tri à bulles. Pour échanger deux joueurs, utilisez une variable temporaire de type `Player`.

## Étape 8 — Finaliser `main`

Le programme doit saisir le nombre de joueurs, allouer le tableau, saisir les joueurs, afficher la liste et la moyenne, effectuer une recherche, trier et afficher le classement, puis libérer la mémoire.

## Compilation

```bash
gcc -Wall -Wextra -ansi -pedantic-errors tournoi.c -o tournoi
```

## Cas à essayer

- un seul joueur ;
- plusieurs performances différentes ;
- deux performances identiques ;
- une recherche positive et une recherche négative.

Le but n’est pas d’aller vite : chaque étudiant doit pouvoir expliquer ce que contient chaque variable et ce que fait chaque fonction.
