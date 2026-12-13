# Silo

Application GTK4/libadwaita de gestion du dépôt GitLab personnel **CACHYOS-Setup** : clone, état local/distant, pull et push.

Le nom du paquet Arch est **silo-ogu** (suffixe `-ogu` comme les autres applis maison). Le nom affiché dans GNOME et la commande sont **Silo** et `silo`.

## Installation

Depuis ce dossier :

```fish
sudo pacman -U ./silo-ogu-2.0.0-4-any.pkg.tar.zst
```

Le jeton GitLab enregistré dans le trousseau GNOME est repris tel quel : rien à ressaisir.

## Changelog

### 2.0.0-4

- Raison de la révision (2.0.0-3 → -4) : remplacement de l'icône par une version plus détaillée (silo orange à toit conique et conduit de remplissage latéral, arrière-plan aux bords nets).

### 2.0.0-2

- Application `io.gitlab.shogu.Silo`, commande `silo`, paquet `silo-ogu`, `/usr/lib/silo/silo.py`, `/usr/lib/silo-askpass`, variable d'environnement `SILO_TOKEN`.
- Icône (un silo orange à toit conique et conduit de remplissage latéral) et icône symbolique. L'icône du bouton Push (`gitlab-symbolic`) est inchangée.
- Le schéma du trousseau (`io.gitlab.shogu.GitLabSync`) n'a pas changé : le jeton est repris tel quel.
- Corrections :
  - Pull automatique au démarrage : en cas de conflit, le rebasage est désormais annulé. Avant, l'échec était avalé et le dépôt restait à moitié rebasé, ce qui bloquait ensuite le bouton.
  - « Recloner le dépôt » : si la corbeille est indisponible, le dossier est déplacé en `….sauvegarde-AAAAMMJJ-HHMMSS` au lieu d'être supprimé définitivement.
  - Le jeton n'est plus relu dans le trousseau à chaque commande git (un accès D-Bus par commande, qui pouvait figer la fenêtre) : lecture unique, mise à jour à l'enregistrement.
  - « Ne pas envoyer les nouveaux » : les chemins déjà présents dans `.git/info/exclude` ne sont plus ajoutés en double.

### 1.8.3-4 — Pull explicite (robustesse sans upstream)

Les `git pull` précisent désormais `origin <branche>`, ce qui rend l'appli indépendante de l'upstream configuré.

### 1.8.3-3 — Icône symbolique de l'application

Ajout de l'icône symbolique pour la barre supérieure GNOME.

### 1.8.3-2 — Icône du bouton Push

Installation de `gitlab-symbolic.svg` (le thème du système n'en fournit pas).

### 1.8.3 — Protection contre les conflits Git résiduels

Vérification de `git ls-files -u` en plus des marqueurs de rebase, merge, cherry-pick et revert, pour ne jamais lancer `git reset --soft` sur un index en conflit.

### 1.8.2 — Séparation UI envoyés/supprimés et liste complète

Deux groupes (fichiers à envoyer / fichiers supprimés) et lecture de `git status -z` en octets bruts, pour afficher tous les fichiers en attente.

## Reconstruction

Depuis ce dossier :

```fish
makepkg -f
```

Dépendances d'exécution : `python`, `python-gobject`, `gtk4`, `libadwaita`, `libsecret`, `git` et `openssh`.

## Désinstallation

```fish
sudo pacman -Rns silo-ogu
```
