// Exercice 2 — Pourquoi ma fonction ne change-t-elle rien ? -- BUG
//
// Ici la fonction copie la valeur de l'entier, cette copie sera effacé à la sortie de la
// fonction et les modifications seront perdues
// Il faut à la place copier une adresse, et effectuer les modifications sur la valeur
// pointée par l'adresse

#include <stdio.h>

void doubler(int *nombre) {
    *nombre *= 2;
}

int main(void) {
    int valeur = 12;

    doubler(&valeur);

    printf("Valeur doublee : %d\n", valeur);

    return 0;
}
