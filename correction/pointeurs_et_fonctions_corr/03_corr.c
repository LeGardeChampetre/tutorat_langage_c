// Exercice 3 — Corriger une mesure
//
// Objectif : comprendre le passage des paramètres par valeur.
//
// Un capteur fournit une mesure qui doit être corrigée en ajoutant un décalage de calibration.
// Attention, le code fourni peut nécessiter des corrections pour fonctionner... :)
//
// Ici pareil que l'exo 02, on veut modifier la valeur passée en argument dans la fonction
// il faut donc utiliser un pointeur (ce n'est pas nécessaire pour décalage qui n'est pas modifié)

#include <stdio.h>

void corriger_mesure(float *mesure, float decalage) {
    // TODO : modifier la mesure en lui ajoutant le décalage.
    *mesure += decalage;
}

int main(void) {
    float temperature = 18.5;

    corriger_mesure(&temperature, 2.0);

    printf("Temperature corrigee : %.1f\n", temperature);

    return 0;
}
