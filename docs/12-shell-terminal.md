# 12 — Shell & terminal

[Accueil](../README.md) · [Précédent](11-applications-vibe-coded.md) · [Suivant](13-vivaldi.md)

> **Dans ce chapitre :** intégration de Ptyxis à Nautilus, configuration de Fish, GNOME Text Editor, Micro et Pamac.

- [12.1 Intégrer Ptyxis à Nautilus et aux outils CachyOS](#121--intégrer-ptyxis-à-nautilus-et-aux-outils-cachyos)
- [12.2 Fish, GNOME Text Editor et Micro](#122--fish-gnome-text-editor-et-micro)
- [12.3 Pamac et le lanceur de mise à jour](#123--pamac-et-le-lanceur-de-mise-à-jour)

## 12.1 — Intégrer Ptyxis à Nautilus et aux outils CachyOS

Installer **nautilus-tools-ogu** pour intégrer directement Ptyxis à Nautilus et étendre son menu contextuel. L'extension native ajoute notamment :

- **Ouvrir dans un terminal** : lance Ptyxis dans le dossier affiché ou sélectionné.
- **Ouvrir en root** : ouvre le dossier avec les droits administrateur.
- **Terminal intégré** : affiche un terminal dans le panneau inférieur de Nautilus ; l'affichage se bascule avec **F4** ou le bouton dédié.
- **Copier le chemin** : clic droit sur un ou plusieurs éléments copie leur chemin complet dans le presse-papiers. Avec plusieurs éléments, chaque chemin occupe une ligne.
- **Ouvrir dans OpenCode** : clic droit sur un dossier (ou en zone vide) → ouvre une session `opencode` dans ce dossier.
- **Changer l'icône des favoris** : clic droit sur un favori de la sidebar → choisir une icône symbolique ; **Réinitialiser** restaure l'icône native.
- **Dossiers récents et fréquents (0.8)** : à l'ouverture de la recherche Nautilus, une liste propose les cinq derniers dossiers ouverts et les cinq plus visités selon zoxide, sans doublon. Elle se filtre pendant la saisie, ouvre au clic dans l'onglet courant ou au clic du milieu dans un nouvel onglet, et ajoute les visites à zoxide. Sans zoxide, seuls les récents sont affichés. Historique : `~/.local/state/nautilus-tools-ogu/recent-folders` (50 dossiers maximum). Les chemins temporaires, caches, supports amovibles et montages GVfs sont exclus. Requiert Nautilus 47 ou plus récent.
- **Terminal (0.9)** : le terminal suit Nautilus (`cd` dans le même dossier), accepte un fichier en **glisser-déposer** (chemin inséré, entre guillemets si besoin) et a une **poignée** discrète comme ailleurs dans GNOME.
- **Vue divisée (0.10)** : un bouton (ou **F3**) à côté du Terminal ajoute un second panneau Nautilus à droite (ou le ferme). Le **panneau actif** est celui qu'on clique : la barre d'en-tête, la recherche, les raccourcis (Alt+↑, Ctrl+A…) et le terminal le suivent. Le **glisser-déposer** entre les panneaux déplace ou copie ; **Ctrl+W** dans le second panneau le ferme (et pas l'onglet). Au **clic droit**, « Déplacer vers… » / « Copier vers… » envoient la sélection dans le dossier de l'autre panneau (vue divisée ouverte seulement).
- **Page « Outils » (0.11)** : dans les Préférences de Nautilus (`Ctrl+,`), un interrupteur par fonction (terminal intégré, vue scindée, dossiers récents et fréquents, icônes des favoris, filtres de recherche, menu contextuel, onglet Paquet). Effet immédiat, sauf les filtres en tuiles (nouveaux onglets et fenêtres). Référence : [README de Nautilus-tools](../Ressources/Logiciels/Nautilus/Outils/Nautilus-tools/README.md).
- **Arborescence de la barre latérale (0.12)** : une flèche à droite du dossier personnel, des favoris et des disques déplie leurs sous-dossiers sur plusieurs niveaux (interrupteur dans les Préférences › Outils › Navigation) ; la ligne du dossier ouvert peut être surlignée (0.12.1).
- **Fichiers cachés masqués à l'ouverture (0.12.2)** : les fichiers cachés repartent masqués à chaque ouverture de Fichiers, même s'ils étaient affichés (`Ctrl+H`) à la fermeture ; fermer la dernière fenêtre suffit, même si Nautilus reste lancé en arrière-plan. Les fenêtres « Ouvrir » / « Enregistrer » des applis GTK 4 partagent ce réglage. Interrupteur dans Préférences › Outils › Navigation.

Le paquet compilé **nautilus-tools-ogu 0.12.2** est fourni dans [Ressources/Logiciels/Nautilus/Outils/Nautilus-tools](../Ressources/Logiciels/Nautilus/Outils/Nautilus-tools/), avec son archive de sources. L'installer depuis la racine du dépôt :

```fish
sudo pacman -U "Ressources/Logiciels/Nautilus/Outils/Nautilus-tools/"*.pkg.tar.zst
nautilus -q
```

Rouvrir Nautilus pour retrouver les actions. Le dossier de dépôt contient un README avec la procédure.

## 12.2 — Fish, GNOME Text Editor et Micro

### Cache Python — variable d'environnement

Rediriger les caches `.pyc` de Python vers `~/.cache/python`, **avant d'installer les applis Python** :

```fish
mkdir -p ~/.config/environment.d
echo 'PYTHONPYCACHEPREFIX=${HOME}/.cache/python' > ~/.config/environment.d/python.conf
```

Vérifier dans fish : `echo $PYTHONPYCACHEPREFIX` doit afficher `/home/ogu/.cache/python` (variable chargée à la prochaine ouverture de session).

### Zoxide avec Fish

Installer puis ajouter dans `~/.config/fish/config.fish` :

```fish
sudo pacman -S zoxide
zoxide init fish | source
alias to='z'
```

Recharger : `source ~/.config/fish/config.fish`

`cd` reste le `cd` natif de Fish ; `z` et `to` utilisent zoxide.

```fish
to musique
zi
zoxide query -l
zoxide add ~/MonDossier
```

Configurer Ptyxis et **GNOME Text Editor**, puis installer les fichiers Fish du dépôt dans les emplacements correspondants :

- `Ressources/Logiciels/Fish/config.fish` → `~/.config/fish/config.fish` : alias (dont `upgrade` → mise à jour Pamac + AUR), abréviations, éditeurs et configuration générale ;
- `Ressources/Logiciels/Fish/functions/` → `~/.config/fish/functions/` : fonctions personnelles autoloadées (dont `rosetta`, l'aide-mémoire Pacman ↔ Pamac) ;

Créer le répertoire puis copier les fichiers depuis la racine du dépôt :

```fish
mkdir -p ~/.config/fish/functions
cp "Ressources/Logiciels/Fish/config.fish" ~/.config/fish/config.fish
cp Ressources/Logiciels/Fish/functions/*.fish ~/.config/fish/functions/
```

Recharger la configuration :

```fish
source ~/.config/fish/config.fish
```

Les fonctions Fish (dont `rosetta` et les alias AUR) sont chargées automatiquement au démarrage. Saisir `rosetta -p` dans une nouvelle commande pour afficher l'aide-mémoire Pacman ↔ Pamac (recherche, installation dépôt/AUR, mise à jour, nettoyage du cache).

Dans GNOME Text Editor, ajuster les préférences internes et désactiver la correction orthographique ; le mémo l'utilise pour éviter les avertissements observés lors d'un lancement en ligne de commande.

Pour Micro, créer le dossier puis éditer le fichier :

```fish
mkdir -p ~/.config/micro
gnome-text-editor ~/.config/micro/settings.json
```

Insérer ces valeurs dans l'objet JSON existant, ou utiliser ce contenu si le fichier est neuf :

```json
{
  "keymenu": true,
  "mkparents": true
}
```

## 12.3 — Pamac et le lanceur de mise à jour

Le setup met à jour le système via **Pamac** : dépôts officiels par Pacman, AUR par Pamac. Les opérations de contrôle après mise à jour restent dans [Maintenance](14-maintenance.md).

### Installer le lanceur personnel

Le script versionné dans `Ressources/Scripts/update-system.sh` ouvre Ptyxis, vérifie si `/boot` est monté, tente de le monter si nécessaire et annule la mise à jour si cette tentative échoue. Si le montage est disponible, il lance les mises à jour des dépôts officiels (pacman) puis de l'AUR (pamac). La tuile **Mise à jour** de Quick Settings est le point d'entrée graphique vers ce script ; le chemin du script (`~/.local/bin/update-system.sh`) est sélectionnable dans les préférences de Quick Settings. Pour les contrôles après mise à jour, voir [14 — Maintenance](14-maintenance.md).

Depuis la racine du dépôt, installer le script dans le dossier personnel :

```fish
mkdir -p ~/.local/bin
install -Dm755 "Ressources/Scripts/update-system.sh" ~/.local/bin/update-system.sh
```

Créer ou conserver un lanceur de bureau qui exécute `/home/ogu/.local/bin/update-system.sh`, ou lier la tuile Mise à jour de Quick Settings à ce chemin. L'adapter si le nom du dossier personnel diffère.

Le hook Pacman qui protège également les mises à jour lancées en dehors de ce lanceur est documenté dans [Boot & kernel — protection de `/boot`](03-boot-kernel.md#37--protéger-les-transactions-noyau-si-boot-nest-pas-monté).

### Mises à jour AUR

Les paquets AUR sont gérés par Pamac : `pamac upgrade --aur` met à jour l'AUR après `pacman -Syu` pour les dépôts officiels. L'alias Fish `upgrade` enchaîne les deux.

### Réglages Pamac

Réglages appliqués dans les préférences de Pamac (fichier `/etc/pamac.conf`) :

- `EnableAUR` — accès aux paquets de l'AUR.
- `CheckAURUpdates` — surveiller les mises à jour AUR.
- `EnableDowngrade` — autoriser les rétrogradations de paquets.
- `RemoveUnrequiredDeps` — retirer aussi les dépendances devenues inutiles.
- `SimpleInstall` — ne pas chercher de mise à jour avant une installation.
- `RefreshPeriod = 0` — désactiver la vérification périodique d'actualités.
- `BuildDirectory = /var/tmp` — compiler l'AUR dans `/var/tmp`.
- `KeepNumPackages = 1` — garder une seule version par paquet dans le cache.
- `MaxParallelDownloads = 10` — télécharger jusqu'à 10 paquets en parallèle.

À chaque mise à jour du paquet Pamac, un fichier `/etc/pamac.conf.pacnew` est créé avec les valeurs par défaut ; ne pas le fusionner (le fichier en place est volontairement personnalisé).

---

[Accueil](../README.md) · [Précédent](11-applications-vibe-coded.md) · [Suivant](13-vivaldi.md)
