# 🐱 CatEscape

![Version](https://img.shields.io/badge/version-0.1.0-blue)
![Godot](https://img.shields.io/badge/Godot-4.x-478CBF)
![Language](https://img.shields.io/badge/language-GDScript-green)
![Status](https://img.shields.io/badge/status-In_Development-orange)

## 🎮 Présentation

**CatEscape** est un jeu de type Endless Runner 2D développé avec Godot Engine.

Le joueur incarne un chat poursuivi par un pitbull. Son objectif est de survivre le plus longtemps possible en évitant les obstacles dans un environnement urbain généré continuellement.

Chaque collision rapproche le poursuivant. Plus la partie avance, plus la vitesse augmente et plus les réflexes du joueur sont mis à l'épreuve.

## ✨ Fonctionnalités

- Déplacement automatique du personnage.
- Système de saut.
- Personnages animés.
- Génération infinie des obstacles.
- Décor urbain avec effet de parallaxe.
- Difficulté progressive.
- Système dynamique de poursuite.
- Récupération progressive après une période sans collision.
- Jauge de danger.
- Score en temps réel.
- Sauvegarde locale du meilleur record.
- Menu principal.
- Système de pause.
- Écran Game Over.
- Redémarrage rapide.
- Commandes tactiles.
- Musiques et effets sonores.

## 🕹️ Commandes

| Action | Commande |
|---|---|
| Sauter | Espace |
| Mettre en pause | Échap |
| Reprendre | Échap |
| Démarrer / Rejouer | Entrée |
| Sauter sur mobile | Bouton tactile |

## 🛠️ Technologies

- **Moteur :** Godot Engine 4.x
- **Langage :** GDScript
- **Renderer :** Compatibility
- **Type :** Endless Runner 2D
- **Style graphique :** Pixel Art
- **Versionnement :** Git
- **Budget de développement visé :** 0 €

## 📁 Architecture du projet

```text
CatEscape/
├── assets/
│   ├── audio/
│   ├── backgrounds/
│   ├── characters/
│   │   ├── cat/
│   │   └── chaser/
│   └── obstacles/
├── resources/
│   └── chaser_frames.tres
├── scenes/
│   ├── main.tscn
│   ├── player.tscn
│   ├── chaser.tscn
│   └── obstacle.tscn
├── scripts/
│   ├── game_manager.gd
│   ├── player.gd
│   ├── chaser.gd
│   ├── obstacle.gd
│   └── hud.gd
├── .gitignore
├── README.md
└── project.godot
```

## ⚙️ Architecture technique

| Script | Responsabilité |
|---|---|
| `game_manager.gd` | États du jeu, difficulté, génération, score et sauvegarde |
| `player.gd` | Physique, saut, animations et dégâts |
| `chaser.gd` | Poursuite, capture et récupération de distance |
| `obstacle.gd` | Déplacement, collisions et suppression des obstacles |
| `hud.gd` | Interface, menus, commandes tactiles et indicateurs |

Le projet utilise une architecture modulaire basée sur les scènes, les signaux et les ressources de Godot.

## 🚀 Installation

### Prérequis

- Godot Engine 4.3 ou supérieur.
- Git (facultatif pour jouer).

### Lancement

1. Télécharger ou cloner le projet.
2. Ouvrir Godot Engine.
3. Importer le fichier `project.godot`.
4. Ouvrir le projet.
5. Appuyer sur `F5`.

Aucune dépendance externe n'est nécessaire.

## 🗺️ Roadmap

### Phase 1 — MVP (v0.1.0)

- [x] Personnage principal
- [x] Poursuivant
- [x] Animations
- [x] Obstacles
- [x] Génération infinie
- [x] Décor parallaxe
- [x] Difficulté progressive
- [x] Système de poursuite
- [x] Score et record
- [x] Menu principal
- [x] Game Over
- [x] Pause
- [x] Commandes tactiles

### Phase 2 — Gameplay (v0.2.0)

- [ ] Collecte de poissons
- [ ] Monnaie virtuelle
- [ ] Sauvegarde de la progression
- [ ] Double saut
- [ ] Glissade
- [ ] Nouveaux obstacles
- [ ] Bonus temporaires
- [ ] Pouvoirs spéciaux
- [ ] Particules et effets visuels

### Phase 3 — Progression (v0.3.0)

- [ ] Boutique
- [ ] Skins du chat
- [ ] Missions quotidiennes
- [ ] Succès
- [ ] Nouveaux environnements
- [ ] Cycle jour/nuit
- [ ] Statistiques du joueur

### Phase 4 — Publication (v1.0.0)

- [ ] Refonte graphique des menus
- [ ] Paramètres audio
- [ ] Optimisation des performances
- [ ] Export Web
- [ ] Export Windows
- [ ] Export Android
- [ ] Tests utilisateurs
- [ ] Équilibrage du gameplay
- [ ] Vérification des licences des ressources
- [ ] Publication officielle
- [ ] Monétisation facultative

## 🖥️ Plateformes

| Plateforme | Statut |
|---|---|
| Windows | Développement |
| Linux | Prévu |
| macOS | Prévu |
| Web / HTML5 | Prévu |
| Android | Prévu |
| iOS | À étudier |

## 📌 Objectifs du projet

- Développer un jeu indépendant complet.
- Approfondir les compétences en développement de jeux vidéo.
- Maîtriser Godot et GDScript.
- Concevoir une architecture maintenable et évolutive.
- Optimiser le jeu pour les configurations modestes.
- Publier un jeu accessible au plus grand nombre.
- Explorer les possibilités de rentabilisation d'un jeu indépendant.

## 📜 Historique des versions

### v0.1.0 — Playable MVP

Première version jouable comprenant les mécaniques principales, les personnages animés, la poursuite, les obstacles, le score, les menus et la sauvegarde du record.

## 👨‍💻 Auteur

**Aaron Amani**

Développeur indépendant — CatEscape.

## ⚖️ Licence

Tous droits réservés sur les éléments originaux du projet.

Les ressources tierces restent soumises à leurs licences respectives.

---

**CatEscape — Run. Jump. Survive.**
