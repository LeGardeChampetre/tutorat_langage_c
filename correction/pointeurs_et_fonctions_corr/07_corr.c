// Exercice 7 — Deux pointeurs, une seule variable ? -- BUG
//
// Si on ne change rien, valeur vaut 25 au moment du print alors que p n'est plus censé pointer vers valeur mais
// vers autre, la ligne *p=25; devrait donc affecter autre et pas valeur qui doit rester à 10. Pour ça, vu qu'on veut
// modifier le pointeur, on appelle alors dans la fonction le pointeur du pointeur
//
// p' --> p --X-> valeur
//          --> autre

#include <stdio.h>

void modifier_pointeur(int **p) {
    int autre = 50;
    *p = &autre;
}

int main(void) {
    int valeur = 10;
    int *p = &valeur;

    modifier_pointeur(&p);

    *p = 25;

    printf("Valeur : %d\n", valeur);

    return 0;
}
