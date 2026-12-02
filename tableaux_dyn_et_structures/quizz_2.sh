#!/usr/bin/env bash
# Quiz B — Structures et tableaux de structures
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
  printf "${GRAY}Prédisez le résultat, puis expliquez la syntaxe utilisée.${RESET}\n\n"
  show_code "$3"
  pause
  printf "\n${GREEN}${BOLD}Résultat attendu${RESET}\n%s\n" "$4"
  printf "\n${BLUE}${BOLD}Explication${RESET}\n%s\n" "$5"
  pause
}
clear 2>/dev/null || true
printf "${CYAN}${BOLD}QUIZ B — STRUCTURES ET TABLEAUX DE STRUCTURES${RESET}\n\n"
printf "Quiz oral de prédiction : aucune réponse saisie, aucun score.\n"
printf "On découvre les structures, puis on les combine aux pointeurs.\n"
pause

question "1/6" "Déclarer une structure avec typedef" \
'typedef struct {
    int elo;
    double performance;
} Player;

Player joueur;
joueur.elo = 1500;
joueur.performance = 1620.5;
printf("%d %.1f\n", joueur.elo, joueur.performance);' \
'1500 1620.5' \
'typedef crée le nom de type Player pour cette structure. joueur est une variable structure : on accède à ses champs avec le point.'

question "2/6" "Accéder à un champ avec le point" \
'typedef struct {
    int numero;
    float temperature;
} Capteur;
Capteur c;
c.numero = 12;
c.temperature = 21.5;
printf("%d %.1f\n", c.numero, c.temperature);' \
'12 21.5' \
'c est une variable de type Capteur. Le point sert à accéder directement aux champs de cette variable.'

question "3/6" "Accéder à un champ avec la flèche" \
'typedef struct {
    int elo;
} Player;
Player joueur;
Player *p = &joueur;
p->elo = 1700;
printf("%d\n", joueur.elo);' \
'1700' \
'p contient l adresse de joueur. -> accède à un champ à travers un pointeur vers une structure. p->elo est équivalent à (*p).elo.'

question "4/6" "Deux syntaxes, même champ" \
'typedef struct {
    int score;
} Resultat;
Resultat r;
Resultat *p = &r;
p->score = 25;
(*p).score = (*p).score + 5;
printf("%d\n", r.score);' \
'30' \
'p->score et (*p).score désignent le même champ. Les parenthèses sont nécessaires dans (*p).score. La variable r voit la modification car p pointe vers elle.'

question "5/6" "Un tableau dynamique de structures" \
'typedef struct {
    int numero;
    int score;
} Joueur;
Joueur *equipe = malloc(3 * sizeof *equipe);
if (equipe != NULL) {
    equipe[1].numero = 8;
    equipe[1].score = 14;
    printf("%d %d\n", equipe[1].numero, equipe[1].score);
    free(equipe);
}' \
'8 14' \
'equipe pointe vers le premier élément d un bloc contenant trois Joueur. equipe[1] est une structure, donc on utilise le point pour accéder à ses champs. sizeof *equipe donne la taille d un Joueur.'

question "6/6" "Échanger deux structures" \
'typedef struct {
    int numero;
    int score;
} Joueur;
Joueur a = {1, 10};
Joueur b = {2, 20};
Joueur temp;
temp = a;
a = b;
b = temp;
printf("%d:%d %d:%d\n", a.numero, a.score, b.numero, b.score);' \
'2:20 1:10' \
'En C, on peut affecter une structure entière à une autre structure du même type. La variable temporaire conserve la première structure pendant l échange. C est le même principe que swap, appliqué à plusieurs champs.'

clear 2>/dev/null || true
printf "${CYAN}${BOLD}FIN DU QUIZ B${RESET}\n\n"
printf "Notions : typedef struct, champs, point, flèche, pointeurs et tableaux de structures.\n"
printf "${DIM}Transition : compléter une structure Player, puis créer un tableau dynamique de joueurs.${RESET}\n"
