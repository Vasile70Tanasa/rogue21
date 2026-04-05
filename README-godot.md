# Rogue 21 Godot Port

Acesta este un port inițial al jocului din `blackjack-rogue.html` către Godot 4.

Structură:

- `project.godot` pornește proiectul.
- `scenes/main.tscn` este scena principală.
- `scripts/game_state.gd` conține logica de joc.
- `scripts/main.gd` controlează UI-ul și flow-ul dintre stări.

Ce este deja portat:

- loop-ul de blackjack;
- blinds, target progress și vieți;
- boss rules: `shark`, `mirror`, `flood`;
- running count, true count, decks left;
- shop-ul dintre blinds;
- cumpărare/vânzare jokers;
- calculul bonusurilor pentru jokers;
- overlay-uri pentru rezultat, boss, game over și victory.

Cum îl deschizi:

1. Deschide folderul repo în Godot 4.2+.
2. Rulează scena principală `res://scenes/main.tscn`.

Ce merită făcut în continuare:

- rafinare vizuală pentru cards/chips/shop;
- animații de deal mai apropiate de versiunea HTML;
- extragerea fiecărui modal/card în scene separate reutilizabile;
- salvare de run și audio.
