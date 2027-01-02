# Nautilus-tools-ogu — intégration Ptyxis à Nautilus

Ce dossier accueille le paquet Arch compilé **nautilus-tools-ogu**. Déposer ici manuellement le fichier `.pkg.tar.zst`.

L'extension, native (une bibliothèque `libnautilus-tools-ogu.so`), ajoute les actions suivantes à Nautilus.

Version fournie : **0.12.2** (paquet `nautilus-tools-ogu-0.12.2-1-x86_64.pkg.tar.zst`, sources `nautilus-tools-ogu-0.12.2-sources.tar.gz`).

### Fichiers cachés masqués à l'ouverture (0.12.2)

Les fichiers cachés sont masqués à chaque ouverture de Fichiers, même s'ils étaient affichés (<kbd>Ctrl</kbd>+<kbd>H</kbd>) à la fermeture : fermer la dernière fenêtre suffit, même si Nautilus reste lancé en arrière-plan. Les fenêtres « Ouvrir » / « Enregistrer » des applis GTK 4 partagent ce réglage et repartent masquées aussi. Un interrupteur **« Fichiers cachés masqués à l'ouverture »** se trouve dans Préférences › Outils › Navigation.

### Arborescence de la barre latérale (0.12)

Une flèche à droite du dossier personnel, des favoris (`/` compris) et des disques déplie leurs sous-dossiers sur plusieurs niveaux (dossiers cachés exclus ; pas de flèche sur Favoris, Réseau ni Corbeille). Un clic sur le nom ouvre le dossier, un clic du milieu ou <kbd>Ctrl</kbd>+clic ouvre un nouvel onglet. Des fichiers lâchés sur un sous-dossier y vont par les opérations de Nautilus (progression, conflits, annulation) : déplacés sur le même disque, copiés sinon. Ce qui est déplié le reste jusqu'à la fermeture de Nautilus et suit les sous-dossiers créés, renommés ou supprimés ; un interrupteur « Arborescence dans la barre latérale » se trouve dans Préférences › Outils › Navigation. Depuis la 0.12.1, la ligne du dossier ouvert est en surbrillance, du même gris qu'un favori sélectionné ; si le dossier est replié, rien n'est mis en évidence et rien ne se déplie tout seul.

### Page « Outils » des Préférences (0.11.0)

Une page **Outils** apparaît dans les Préférences de Nautilus (`Ctrl+,`), avec un interrupteur par fonction (tout est activé par défaut) :

- **Terminal intégré** : terminal sous les fichiers, suivi du dossier du terminal, profil Ptyxis et raccourcis clavier.
- **Navigation** : vue scindée, dossiers récents et fréquents, icônes des favoris.
- **Recherche** : filtres en tuiles, bouton des filtres dans la barre de chemin, bouton « Informations de recherche » masqué.
- **Menu contextuel** : Ptyxis, OpenCode, administrateur, copier le chemin, déplacer/copier vers l'autre panneau, retrait de « Courriel » et « Extraire ici ».
- **Propriétés** : onglet « Paquet ».

L'effet est immédiat (boutons masqués, terminal ou vue scindée refermés), sauf pour les filtres en tuiles qui s'appliquent aux nouveaux onglets et fenêtres. L'ancienne fenêtre « Préférences du terminal » est remplacée : son entrée dans le menu du terminal ouvre cette page.

### Actions de terminal et de fichiers

- **Ouvrir dans un terminal** : lance Ptyxis dans le dossier affiché ou sélectionné.
- **Ouvrir en root** : ouvre le dossier avec les droits administrateur.
- **Terminal intégré** : affiche un terminal dans le panneau inférieur de Nautilus, avec bascule par **F4** ou le bouton dédié.
- **Copier le chemin** : clic droit sur un ou plusieurs éléments copie leur chemin complet dans le presse-papiers ; avec plusieurs éléments, un chemin est copié par ligne.
- **Ouvrir dans OpenCode** : clic droit sur un **dossier** (ou dans une **zone vide**) → ouvre une session `opencode` dans ce dossier via Ptyxis (`ptyxis -d <dossier> -x opencode`). L'entrée n'apparaît que lorsqu'un seul dossier est sélectionné.

### Icônes des favoris

- **Changer l'icône des favoris** : clic droit sur un favori de la barre latérale → **Changer l'icône** pour sélectionner une icône symbolique du thème courant ; **Réinitialiser** restaure l'icône native.
- Depuis la **0.10.8**, les icônes personnalisées des favoris s'affichent aussi dans la fenêtre **« Déplacer vers… »** / **« Copier vers… »**.

### Dossiers récents et fréquents (0.8)

À l'ouverture de la recherche (loupe, `Ctrl+F` ou frappe directe dans un dossier), une liste centrée sous la loupe propose :

- **Récents** : les 5 derniers dossiers ouverts dans Nautilus ;
- **Fréquents** : les 5 dossiers les plus visités selon zoxide, sans doublon avec les récents.

La liste suit le texte tapé (mots n'importe où dans le chemin, dans l'ordre : `cours tm` → `TMCV2`) et disparaît quand aucun dossier ne correspond. Elle ne prend jamais le clavier : la recherche classique marche comme avant.

Depuis la **0.10.3**, chaque suggestion affiche la **vraie icône du dossier** (celle du thème courant pour son type), au lieu de l'icône générique de dossier.

- Clic : ouvre le dossier dans l'onglet courant. Clic du milieu : dans un nouvel onglet.
- Chaque dossier ouvert dans Nautilus est ajouté à zoxide (`zoxide add`) : `z` dans le terminal le connaît aussi.
- Exclus : `/tmp`, `/var/tmp`, `~/.cache`, `/run/media`, `/media`, `/mnt`, montages GVfs. Changer d'onglet ne compte pas comme une visite.
- Historique des récents : `~/.local/state/nautilus-tools-ogu/recent-folders` (50 dossiers au plus).
- Sans zoxide : seulement les récents. Si une mise à jour de Nautilus fait disparaître le champ de recherche interne, un bouton dans la barre d'en-tête prend le relais.

Nécessite Nautilus 47 ou plus récent (action `slot.open-location`).

Nautilus n'expose pas d'API officielle pour modifier les lignes de sa sidebar : cette fonction parcourt donc l'arbre de widgets GTK interne. Une future version majeure peut nécessiter une adaptation.

### Terminal (0.9)

- **`cd` dans le terminal** : Nautilus suit et va dans le même dossier.
- **Glisser-déposer** : un fichier déposé sur le terminal y insère son chemin, entre guillemets si besoin.
- **Poignée du terminal** : un simple trait fin, comme ailleurs dans GNOME.

### Vue divisée (0.10)

- **Bouton** (ou **F3**) à côté du Terminal : ajoute un second panneau Nautilus à droite (ou le ferme).
- **Panneau actif** : celui qu'on clique. La barre d'en-tête, la recherche, les raccourcis (Alt+↑, Ctrl+A…) et le terminal le suivent.
- **Glisser-déposer** entre les deux panneaux pour déplacer ou copier.
- **Ctrl+W** dans le second panneau le ferme (et pas l'onglet).
- **Clic droit** « Déplacer vers… » / « Copier vers… » : envoie la sélection dans le dossier de l'autre panneau (vue divisée ouverte seulement).

Depuis la version 0.4.0, l'extension retouche aussi le menu du clic droit de Nautilus :

- **Courriel…** est retiré.
- **Extraire ici** (ajouté par File Roller) est retiré : il fait doublon avec **Extraire** de Nautilus.
- **Copier vers…** et **Déplacer vers…** ouvrent le sélecteur de dossier moderne de Nautilus (portail GNOME) au lieu de l'ancien sélecteur GTK. La copie ou le déplacement reste fait par Nautilus : barre de progression, gestion des conflits et annulation par **Ctrl+Z** inchangées.

**Extraire vers…** garde l'ancien sélecteur : Nautilus n'expose aucune interface pour lancer une extraction depuis l'extension.

### Filtres de recherche unifiés (0.10.7)

Un seul panneau, celui de la recherche de Nautilus (complété), est partagé entre le bouton de la barre de chemin (juste avant ⋮) et le filtre de la recherche (`Ctrl+F`).

Depuis la **0.10.7**, les types forment une **grille de tuiles** toutes de la même taille, trois par ligne, icône au-dessus du nom. Ordre : Images, Vidéos, Audio / Documents, PDF, Ebooks / Code, Archives, ISO / Paquets, Dossiers, Autre. Les icônes sont harmonisées (même épaisseur de trait) ; Documents, PDF, Code et Archives (une boîte d'archives à poignée) sont dessinées pour l'extension, les autres viennent d'Adwaita.

- **Types de fichiers** : Ebooks (epub, mobi, azw, fb2, bandes dessinées cbz/cbr), Code (scripts, configuration, Markdown, texte brut), Archives, Images ISO et Paquets Arch. Ils se rangent par ordre alphabétique parmi ceux de Nautilus et se combinent avec eux.
- Feuilles de calcul, Texte (remplacé par Code), la section « Correspondance de texte » et le bouton ⓘ « Informations de recherche » ont été retirés.
- **« Date de modification »** se replie : fermée par défaut, ouverte d'office quand une date est choisie. Choix multiples, combinables avec la date.
- Depuis la barre de chemin : la recherche s'ouvre texte vide sur le dossier courant, panneau déplié. Les fichiers des types choisis apparaissent depuis tous les sous-dossiers. **Échap** ou la croix du champ ramène la vue normale et remet les choix à zéro.

À savoir : la recherche de Nautilus 51 parcourt aussi les dossiers cachés (nom en `.` ou listés dans `.hidden`). Leur contenu apparaît donc dans les résultats.

Les `.pkg.tar.zst` gardent leur propre type de fichier, « Paquet Arch Linux » (`application/x-alpm-package`), qui hérite des archives tar.zst. Ils s'ouvrent donc avec les mêmes applis qu'avant.

## Pourquoi « Copier vers… » utilisait l'ancien sélecteur

Depuis GNOME 47, le sélecteur de fichiers moderne est fourni par Nautilus lui-même, via le portail `xdg-desktop-portal-gnome`. Les autres applications (Éditeur de texte, etc.) l'obtiennent en passant par ce portail. Nautilus, lui, désactive le portail de sélection de fichiers pour son propre processus (`gtk_disable_portal_interfaces`), afin de ne pas s'appeler lui-même. Ses propres boîtes de dialogue retombent donc sur l'ancien `GtkFileChooser`. L'extension contourne ce blocage en appelant le portail directement par D-Bus.

## Installation

Depuis la racine du dépôt, après avoir déposé le paquet dans ce dossier :

```fish
sudo pacman -U "Ressources/Logiciels/Nautilus/Outils/Nautilus-tools/"*.pkg.tar.zst
nautilus -q
```

Rouvrir Nautilus après l'installation. La documentation générale se trouve dans [12.1 — Intégrer Ptyxis à Nautilus](../../../../../docs/12-shell-terminal.md#121--intégrer-ptyxis-à-nautilus-et-aux-outils-cachyos).

## Dépannage

Les messages de l'extension s'affichent quand Nautilus est lancé depuis un terminal :

```fish
nautilus -q; nautilus 2>&1 | grep nautilus-tools-ogu
```
