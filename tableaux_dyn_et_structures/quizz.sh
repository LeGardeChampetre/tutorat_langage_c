#!/usr/bin/env bash
# Quiz A — De l'allocation au tableau dynamique
set -u
if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  RESET=$'\033[0m'; BOLD=$'\033[1m'; DIM=$'\033[2m'
  CYAN=$'\033[36m'; YELLOW=$'\033[33m'; GREEN=$'\033[32m'
  BLUE=$'\033[34m'; GRAY=$'\033[90m'
else
  RESET=''; BOLD=''; DIM=''; CYAN=''; YELLOW=''; GREEN=''; BLUE=''; GRAY=''
fi
pause() { printf "\n${DIM}Appuyez sur Entrée pour continuer...${RESET}"; read -r _; }
show_code() {
  printf "${YELLOW}"
  while IFS= read -r line || [[ -n "$line" ]]; do printf "    %s\n" "$line"; done <<< "$1"
  printf "${RESET}"
}
question() {
  clear 2>/dev/null || true
  printf "${CYAN}${BOLD}QUESTION %s — %s${RESET}\n\n" "$1" "$2"
  printf "${GRAY}Prédisez le résultat, puis discutez de votre raisonnement.${RESET}\n\n"
  show_code "$3"
  pause
  printf "\n${GREEN}${BOLD}Résultat attendu${RESET}\n%s\n" "$4"
  printf "\n${BLUE}${BOLD}Explication${RESET}\n%s\n" "$5"
  pause
}
clear 2>/dev/null || true
printf "${CYAN}${BOLD}QUIZ A — DE L'ALLOCATION AU TABLEAU DYNAMIQUE${RESET}\n\n"
printf "Quiz oral de prédiction : aucune réponse saisie, aucun score.\n"
printf "On relie les pointeurs vus précédemment à la mémoire dynamique.\n"
pause

question "1/5" "Un tableau obtenu avec malloc" \
'int *tab = malloc(3 * sizeof *tab);
if (tab != NULL) {
    tab[0] = 10;
    tab[1] = 20;
    printf("%d %d\n", tab[0], tab[1]);
    free(tab);
}' \
'10 20' \
'malloc réserve un bloc pour trois int et renvoie son adresse. On accède aux éléments avec tab[i], comme pour un tableau classique. On vérifie le résultat de malloc, puis on libère le bloc avec free.'

question "2/5" "Deux pointeurs vers le même bloc" \
'int *p = malloc(2 * sizeof *p);
if (p != NULL) {
    p[0] = 5;
    int *q = p;
    q[0] = 42;
    printf("%d\n", p[0]);
    free(p);
}' \
'42' \
'q = p copie l adresse, pas le contenu du tableau. p et q désignent le même bloc : modifier q[0] modifie donc aussi la valeur lue avec p[0]. Le bloc n a été alloué qu une fois, un seul free suffit.'

question "3/5" "Indice ou arithmétique des pointeurs ?" \
'int tab[3] = {4, 8, 12};
printf("%d %d\n", tab[2], *(tab + 2));' \
'12 12' \
'tab[2] et *(tab + 2) désignent le même élément. tab + 2 avance de deux éléments du type pointé, pas de deux octets.'

question "4/5" "Après free, peut-on encore utiliser le pointeur ?" \
'int *tab = malloc(2 * sizeof *tab);
if (tab != NULL) {
    tab[0] = 7;
    free(tab);
    tab = NULL;
    if (tab == NULL)
        puts("Le pointeur est NULL");
}' \
'Le pointeur est NULL' \
'free libère le bloc. Affecter ensuite NULL à tab évite de conserver dans cette variable une adresse qui ne désigne plus un bloc utilisable. Cela ne mettrait pas automatiquement à NULL les éventuelles copies de cette adresse.'

question "5/5" "Agrandir avec realloc" \
'int *tab = malloc(2 * sizeof *tab);
if (tab != NULL) {
    tab[0] = 10;
    tab[1] = 20;
    int *nouveau = realloc(tab, 3 * sizeof *tab);
    if (nouveau != NULL) {
        tab = nouveau;
        tab[2] = 30;
        printf("%d %d %d\n", tab[0], tab[1], tab[2]);
        free(tab);
    } else {
        free(tab);
    }
}' \
'Si realloc réussit : 10 20 30' \
'realloc conserve les anciens éléments, mais peut déplacer le bloc. Le pointeur temporaire évite de perdre l adresse initiale si realloc échoue. La nouvelle case doit être initialisée avant lecture.'

clear 2>/dev/null || true
printf "${CYAN}${BOLD}FIN DU QUIZ A${RESET}\n\n"
printf "Notions : malloc, sizeof, pointeurs, accès aux éléments, free, NULL et realloc.\n"
