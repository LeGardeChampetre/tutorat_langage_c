// Exercice 1 — Convertisseur de température
//
// Objectif : revoir la déclaration d’une fonction, ses paramètres, sa valeur de retour et son appel.
//
// On souhaite convertir une température en degrés Celsius vers des degrés Fahrenheit.
//
// Rappel de la formule :
//
// F = 9/5 * C + 32
//

#include <stdio.h>

// TODO 1 : écrire une fonction qui reçoit une température
// en Celsius et renvoie sa valeur en Fahrenheit.
//
// L'écriture '9.' permet de passer du type int à float pour enlever le warning
float convertisseur(float temp_cel){
    float temp_far = 9./5*temp_cel + 32;
    return temp_far;
}


int main(void) {
    float temperature = 25.0;

    // TODO 2 : appeler la fonction et stocker le résultat.
    float resultat = convertisseur(temperature);

    printf("%.1f degres Celsius = %.1f degres Fahrenheit\n",
           temperature, resultat);

    return 0;
}
