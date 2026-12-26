# Brief — game-install

## Objective

Retrouver League of Legends sur tous les postes (icône d'origine, texte forcé), proposer de l'installer depuis
l'assistant quand il manque, et traduire l'appli dans huit langues de plus.

Cause du défaut d'icône : `associated_client` de `RiotClientInstalls.json` peut être vide alors que le jeu est
installé ; c'était la seule source lue par le lanceur, qui se rabattait sur les icônes par défaut.

## Scope & rules

- Fichiers et installation de Riot en lecture seule ; aucun installeur Riot exécuté pendant le développement.
- Aucun binaire exécuté sans signature valide de l'éditeur attendu.
- Langues de l'appli : fr, en, ja + es, de, it, pt (Brésil), pl, tr, ru, ko. README traduit dans ces
  mêmes langues (demande utilisateur, 2026-12-26).
