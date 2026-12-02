// Exercice 4 — Une mesure oubliée -- BUG
//
// Ici le symbole de comparaison dans la boucle for est '<' et pas '<=' car
// sinon lorsque i vaudra 4 la comparaison sera encore valide et la fonction essaiera
// d'accéder à tab[4] or tab est de taille 4 donc ses indices vont de 0 à 3 :
// accéder à un 5e élément qui n'existe pas représente un accès interdit à la mémoire

#include <stdio.h>

int calculer_somme(int tab[], int taille) {
    int somme = 0;

    for (int i = 0; i < taille; i++) {
        somme += tab[i];
    }

    return somme;
}

int main(void) {
    int mesures[] = {10, 20, 30, 40};
    int taille = 4;

    printf("Somme : %d\n", calculer_somme(mesures, taille));

    return 0;
}
