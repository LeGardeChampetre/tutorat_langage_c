#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char name[30];
    char firstName[30];
    int elo;
    double performance;
} Player;

void displayPlayers(const Player players[], int size);
double averagePerformance(const Player players[], int size);
int findPlayerByName(const Player players[], int size, const char name[]);
void sortByPerformance(Player players[], int size);

int main(void)
{
    int size;
    int i;
    int found;
    char searchedName[30];
    Player *players;

    printf("Number of players: ");
    if (scanf("%d", &size) != 1 || size <= 0) {
        printf("Invalid number of players.\\n");
        return 1;
    }

    players = (Player *)malloc((size_t)size * sizeof *players);
    if (players == NULL) {
        printf("Memory allocation failed.\\n");
        return 1;
    }

    for (i = 0; i < size; i++) {
        printf("\\nPlayer %d\\n", i + 1);
        printf("Name: ");
        if (scanf("%29s", players[i].name) != 1) {
            printf("Invalid input.\\n");
            free(players);
            return 1;
        }
        printf("First name: ");
        if (scanf("%29s", players[i].firstName) != 1) {
            printf("Invalid input.\\n");
            free(players);
            return 1;
        }
        printf("Elo: ");
        if (scanf("%d", &players[i].elo) != 1) {
            printf("Invalid input.\\n");
            free(players);
            return 1;
        }
        printf("Performance: ");
        if (scanf("%lf", &players[i].performance) != 1) {
            printf("Invalid input.\\n");
            free(players);
            return 1;
        }
    }

    printf("\\nInitial players:\\n");
    displayPlayers(players, size);
    printf("\\nAverage performance: %.2f\\n",
           averagePerformance(players, size));

    printf("\\nName to search: ");
    if (scanf("%29s", searchedName) != 1) {
        printf("Invalid input.\\n");
        free(players);
        return 1;
    }

    found = findPlayerByName(players, size, searchedName);
    if (found == -1) {
        printf("Player not found.\\n");
    } else {
        printf("Found: %s %s, Elo %d, performance %.2f\\n",
               players[found].firstName, players[found].name,
               players[found].elo, players[found].performance);
    }

    sortByPerformance(players, size);
    printf("\\nRanking (descending performance):\\n");
    displayPlayers(players, size);

    free(players);
    players = NULL;
    return 0;
}

void displayPlayers(const Player players[], int size)
{
    int i;

    for (i = 0; i < size; i++) {
        printf("%d. %s %s | Elo: %d | Performance: %.2f\\n",
               i + 1, players[i].firstName, players[i].name,
               players[i].elo, players[i].performance);
    }
}

double averagePerformance(const Player players[], int size)
{
    int i;
    double sum;

    if (players == NULL || size <= 0) {
        return 0.0;
    }
    sum = 0.0;
    for (i = 0; i < size; i++) {
        sum += players[i].performance;
    }
    return sum / size;
}

int findPlayerByName(const Player players[], int size, const char name[])
{
    int i;

    if (players == NULL || name == NULL || size <= 0) {
        return -1;
    }
    for (i = 0; i < size; i++) {
        if (strcmp(players[i].name, name) == 0) {
            return i;
        }
    }
    return -1;
}

void sortByPerformance(Player players[], int size)
{
    int i;
    int j;
    Player temporary;

    if (players == NULL || size <= 1) {
        return;
    }
    for (i = 0; i < size - 1; i++) {
        for (j = 0; j < size - 1 - i; j++) {
            if (players[j].performance < players[j + 1].performance) {
                temporary = players[j];
                players[j] = players[j + 1];
                players[j + 1] = temporary;
            }
        }
    }
}
