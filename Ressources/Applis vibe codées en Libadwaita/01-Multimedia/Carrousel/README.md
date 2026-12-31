<p align="center">
  <img src="data/icons/io.gitlab.shogu.Carrousel.svg" width="128" alt="Icône de Carrousel">
</p>

<h1 align="center">Carrousel</h1>

<p align="center">Google Photos et vos photos locales dans une vraie fenêtre GNOME (GTK4 / libadwaita)</p>

---

Carrousel enveloppe [photos.google.com](https://photos.google.com) dans une application GTK4/libadwaita (barre latérale native, recherche dans la barre d'en-tête, téléchargements vers `~/Images`, session conservée) et y ajoute une bibliothèque des photos du disque : toutes les photos au même endroit. L'idée vient de [Verso](https://github.com/jakobhviid/verso), le client GNOME d'Immich, adaptée à Google Photos.

> Projet personnel, non affilié à Google. Usage strictement personnel.

## Pourquoi une enveloppe web et pas un client natif ?

Depuis le 31 mars 2025, l'API Google Photos (Library API) ne permet plus à une application tierce de lire toute la photothèque : seuls les médias créés par l'application elle-même restent accessibles, et la Picker API ne sert qu'à sélectionner quelques photos. Un client natif façon Verso (timeline, carte, recherche, personnes) n'est donc plus possible.

Carrousel utilise l'interface web officielle dans une vue WebKitGTK et l'habille d'une interface libadwaita. On garde ainsi toutes les fonctions de Google Photos : timeline, recherche intelligente, albums, partages, souvenirs, dossier verrouillé.

## Fonctionnalités

### Photos locales

- **Images** : toutes les photos du dossier Images et de ses sous-dossiers, en grille de miniatures classée par mois (date de prise de vue EXIF, à défaut date du fichier).
- **Vrac** : les photos éparpillées ailleurs dans le dossier personnel (Téléchargements, Documents…), regroupées par dossier. Les dossiers cachés ne sont jamais parcourus, ni `node_modules`, `__pycache__`, `build`, `dist`, `target`, `venv`, `site-packages`.
- **Supports externes** : clés USB, cartes SD et disques externes (montés dans `/run/media` ou `/media`) apparaissent dans une section « Supports externes » de la barre latérale dès qu'ils sont branchés, avec un bouton Éjecter ; leurs photos sont classées par dossier, avec la même grille, visionneuse, barre de sélection et clic droit. La section disparaît quand plus aucun support n'est branché.
- **Copie depuis un support** : glisser des photos d'un support vers Images (ou tout dossier du dossier personnel) les **copie** au lieu de les déplacer, avec « Annuler » qui supprime les copies. Entre deux dossiers d'un même support, elles sont déplacées.
- **Filtres du vrac** : images des dépôts de code (dossiers Git) et petites images (moins de 300 px de côté ou de 30 Ko) ignorées par défaut, pour écarter icônes et captures de projets.
- **Dossiers masquables** dans les préférences : un interrupteur par dossier de premier niveau (Dropbox, Documents…), avec ses sous-dossiers directs repliés dessous.
- **Miniatures** partagées avec Fichiers (cache `~/.cache/thumbnails/large`, norme freedesktop), créées en arrière-plan ; la grille s'adapte à la largeur de la fenêtre.
- **Sélection** : clic, <kbd>Ctrl</kbd>+clic pour en ajouter, <kbd>Ctrl</kbd>+<kbd>A</kbd> pour tout, <kbd>Échap</kbd> pour désélectionner.
- **Barre de sélection native** (en bas, dès qu'une photo est sélectionnée) : nombre de photos, Modifier dans Polaroid, Ouvrir avec… (une seule photo, choix de l'application), Copier (à coller dans Fichiers), Déplacer vers… (choix du dossier), Mettre à la corbeille. Mêmes actions au clic droit ; <kbd>Suppr</kbd> met à la corbeille, <kbd>Ctrl</kbd>+<kbd>C</kbd> copie.
- **Visionneuse intégrée** (double-clic sur une photo) : photo en grand ajustée à la fenêtre, double-clic pour passer en taille réelle et revenir ; photo précédente/suivante avec les flèches à l'écran ou <kbd>←</kbd> <kbd>→</kbd>, <kbd>Début</kbd> <kbd>Fin</kbd> ; nom, date de prise de vue et position (3 / 18) en bas ; <kbd>Échap</kbd> ou Précédent pour revenir à la grille. Clic droit et bouton Polaroid disponibles ; une photo retouchée est rechargée automatiquement.
- **Modifier dans Polaroid** : bouton dans la barre du haut (<kbd>Ctrl</kbd>+<kbd>E</kbd>) et clic droit sur une photo, pour les photos sélectionnées. Une fois la retouche enregistrée, la miniature se met à jour toute seule. Le clic droit propose aussi « Ouvrir » et « Afficher dans Fichiers ». Polaroid est repéré par son identifiant `org.gnome.Polaroid` ou toute application dont l'identifiant, le nom ou la commande contient « polaroid » ; s'il est introuvable, le bouton reste grisé.
- **Glisser-déposer** :
  - sur **Images** dans la barre latérale : déplace les photos dans Images ou le sous-dossier choisi ;
  - sur le titre d'un dossier dans **Vrac** : déplace les photos dans ce dossier ;
  - sur la page Google Photos : envoie les photos sur Google (copie) ;
  - vers Fichiers ou une autre application.
- **Annuler** : chaque déplacement peut être annulé depuis le message qui s'affiche. Un nom déjà pris devient `photo (2).jpg`, jamais d'écrasement.
- **Mise à jour automatique** : la bibliothèque est relue à chaque lancement (à la première ouverture d'Images ou de Vrac), puis surveillée en direct. Les dossiers qui contiennent des photos, toute l'arborescence d'Images, Téléchargements et la racine du dossier personnel sont surveillés : une photo ajoutée, supprimée, renommée ou déplacée apparaît (ou disparaît) au bout d'une ou deux secondes, sans rien faire. Seul le dossier concerné est relu.
- **Actualiser** (<kbd>Ctrl</kbd>+<kbd>R</kbd>) relance une recherche complète, utile pour une photo arrivée dans un dossier qui n'en contenait aucune (hors Images et Téléchargements). Un index (`~/.cache/carrousel/local-index.json`) évite de relire les fichiers inchangés.

### Google Photos

- **Barre latérale rangée en catégories** : *Google Photos* (toutes les photos, albums, favoris, récemment ajoutées, partages), *Catégories* (documents, captures d'écran, lieux, vidéos…), *Rangement* (archive, dossier verrouillé, corbeille), et en bas Paramètres et les boutons de Google.
- **Entrées superflues masquées** par défaut (Notifications, Boutique d'impression, Téléchargements de l'application, Aide), ainsi que les albums nommés et les catégories automatiques que Google ajoute à son menu au fil du temps (Réseaux sociaux, Notes, Identité…) : seules les entrées de base s'affichent tant qu'on n'en active pas d'autres ; les doublons sont écartés ; chaque entrée s'affiche ou se masque dans Préférences > Barre latérale.
- **Entrées Google construites à partir du menu de Google** : Carrousel lit les entrées du menu latéral de Google Photos (Photos, Explorer, Partage, Albums, Utilitaires, Archive, Dossier verrouillé, Corbeille…) et les recrée avec des icônes Adwaita. Les adresses viennent de Google : elles restent justes si Google les change. L'entrée active suit la page affichée.
- **Boutons de Google dans la barre latérale** : Créer, Aide, Paramètres, Applications Google et Compte sont regroupés en bas de la barre latérale et déclenchent les vrais boutons de Google.
- **Menus de Google masqués** pour éviter les doublons (option désactivable). Les boutons d'origine sont rendus invisibles sans être retirés, pour que leurs menus s'ouvrent au bon endroit.
- La dernière liste lue est mémorisée : la barre latérale est complète dès le lancement suivant.
- **Recherche** dans la barre d'en-tête, qui lance la recherche intelligente de Google Photos (sujets, lieux, dates, texte dans les images).
- **Session persistante** : on reste connecté d'un lancement à l'autre. « Se déconnecter… » efface cookies et données du site, après confirmation.
- **Barre de sélection native pour Google** : quand des photos sont sélectionnées sur Google Photos, la barre de sélection de Google est masquée et remplacée en bas par une barre Adwaita (barre du bas d'`Adw.ToolbarView`) : nombre de photos, Télécharger dans Images, puis les actions de Google (Partager, Ajouter à…, Supprimer, Plus d'options…). « Commander » et l'impression sont écartés.
- **Export fiable des sélections (photos et vidéos)** : « Télécharger » déclenche l'export de Google lui-même (bouton ou entrée du menu ⋮), qui seul connaît la sélection complète, vidéos et dossier verrouillé compris. L'archive .zip reçue est extraite automatiquement dans un sous-dossier daté d'Images (« Export Google Photos AAAA-MM-JJ HHhMM »), les fichiers techniques .json sont écartés, dates des fichiers conservées, puis l'archive est supprimée. Une archive `Photos-….zip` téléchargée depuis Google Photos est traitée de la même façon. Le dossier d'export apparaît aussitôt dans Images ; il peut être masqué dans les préférences.
- **Clic droit sur la page** : « Modifier une copie dans Polaroid », « Télécharger l'original dans Images » sur une image, « Ouvrir le lien dans le navigateur » sur un lien ; les entrées « Ouvrir dans une nouvelle fenêtre » et les téléchargements bruts de WebKit sont retirés.
- **Barre d'outils native sur une photo ouverte en grand** : la barre d'outils de Google est remplacée en bas par une barre Adwaita : Modifier une copie dans Polaroid, Télécharger dans Images (via le bouton de Google, vidéos comprises), puis les actions de Google (Partager, Zoom, Infos, Favori, Supprimer). L'étoile Favori est pleine ou vide selon l'état réel de la photo. Les boutons généraux de Google (Aide, Applications, Compte, Autres options, Créer), « Plus d'options » et « Modifier » n'y figurent pas : l'éditeur de Google Photos ne fonctionne pas dans WebKitGTK (« Problème lors de l'édition de la photo »), Polaroid le remplace. Le bouton Retour de Google reste en place.
- **Modifier une photo Google dans Polaroid** : quand une photo est ouverte, le bouton Polaroid (<kbd>Ctrl</kbd>+<kbd>E</kbd>) télécharge son original dans un dossier temporaire (`$XDG_RUNTIME_DIR/carrousel-polaroid`, vidé à la fermeture de session) et l'ouvre dans Polaroid. Rien n'arrive dans Images : pour garder la retouche, déplacer le fichier (bouton « Afficher » du message) ou le glisser sur Google Photos.
- **Téléchargements** vers `~/Images`, sans jamais écraser un fichier existant (`photo (2).jpg`…), avec un message et un bouton « Ouvrir » à la fin.
- **Envoi de photos** par glisser-déposer sur la fenêtre, ou par le bouton « Importer » de Google Photos, qui ouvre le sélecteur de fichiers GNOME.
- **Mot de passe Google mémorisé** (optionnel) : après une saisie sur une page de connexion Google, Carrousel propose de mémoriser le mot de passe dans le trousseau GNOME (libsecret, chiffré, jamais en clair sur le disque). Il est ensuite saisi et validé tout seul quand Google le redemande, par exemple à chaque ouverture du dossier verrouillé. La validation en deux étapes reste demandée par Google. Si Google refuse le mot de passe mémorisé, Carrousel ne réessaie pas et propose de le mettre à jour après la nouvelle saisie. « Se déconnecter… » l'oublie aussi ; Préférences > Compte permet de l'oublier ou de ne plus être sollicité.
- **Mode confidentialité** : bouton œil barré dans la barre du haut (<kbd>Ctrl</kbd>+<kbd>H</kbd>) qui floute toutes les images (photos Google, grilles locales et des supports externes, visionneuse) tant qu'il est actif ; les noms et boutons restent lisibles. Désactivé à chaque lancement.
- **Pas de localisation** : les demandes de position de la page Google sont refusées, et le service de localisation de GNOME (GeoClue) n'est jamais sollicité.
- **Liens externes** ouverts dans le navigateur par défaut ; les pages Google (connexion, compte) restent dans Carrousel.
- **Interface adaptative** : la barre latérale se replie sous 640 px de large.
- **Zoom de page** mémorisé, taille et état de la fenêtre mémorisés.
- **Gestes de navigation** au pavé tactile et boutons précédent/suivant de la souris.
- Le processus s'appelle `carrousel` dans le moniteur système.

## Raccourcis clavier

| Action | Raccourci |
|---|---|
| Précédent / Suivant | <kbd>Alt</kbd>+<kbd>←</kbd> / <kbd>Alt</kbd>+<kbd>→</kbd> (ou boutons de la souris) |
| Recharger la page / actualiser les photos locales | <kbd>Ctrl</kbd>+<kbd>R</kbd>, <kbd>F5</kbd> |
| Accueil (Photos) | <kbd>Alt</kbd>+<kbd>Début</kbd> |
| Rechercher | <kbd>Ctrl</kbd>+<kbd>F</kbd>, <kbd>Ctrl</kbd>+<kbd>L</kbd> |
| Afficher / masquer la barre latérale | <kbd>F9</kbd> |
| Préférences | <kbd>Ctrl</kbd>+<kbd>,</kbd> |
| Mode confidentialité (flouter les images) | <kbd>Ctrl</kbd>+<kbd>H</kbd> |
| Mettre à la corbeille / copier (photos locales sélectionnées) | <kbd>Suppr</kbd> / <kbd>Ctrl</kbd>+<kbd>C</kbd> |
| Modifier dans Polaroid (photo locale, ou copie temporaire d'une photo Google ouverte) | <kbd>Ctrl</kbd>+<kbd>E</kbd> |
| Tout sélectionner / désélectionner (photos locales) | <kbd>Ctrl</kbd>+<kbd>A</kbd> / <kbd>Échap</kbd> |
| Zoom avant / arrière / normal | <kbd>Ctrl</kbd>+<kbd>+</kbd> / <kbd>Ctrl</kbd>+<kbd>-</kbd> / <kbd>Ctrl</kbd>+<kbd>0</kbd> |
| Fermer la fenêtre | <kbd>Ctrl</kbd>+<kbd>W</kbd> |
| Quitter | <kbd>Ctrl</kbd>+<kbd>Q</kbd> |

## Installation (Arch Linux / CachyOS)

### Paquet précompilé

```sh
sudo pacman -U carrousel-2.0.1-1-any.pkg.tar.zst
```

### Depuis les sources

```sh
git clone https://gitlab.com/shogu/carrousel.git
cd carrousel
makepkg -si
```

### Dépendances

| Paquet | Rôle |
|---|---|
| `python` | langage de l'application |
| `python-gobject` | liaisons GObject (PyGObject) |
| `python-pillow` | dates EXIF et miniatures des photos locales |
| `libsecret` | mot de passe Google dans le trousseau GNOME |
| `gtk4` | boîte à outils graphique |
| `libadwaita` | composants GNOME (≥ 1.5) |
| `webkitgtk-6.0` | moteur web |

Les hooks pacman de `glib2`, `gtk-update-icon-cache` et `desktop-file-utils` compilent le schéma GSettings et mettent à jour les caches d'icônes et de menus à l'installation.

## Utilisation

1. Lancer **Carrousel** depuis la vue des activités.
2. Se connecter à son compte Google dans la fenêtre (une seule fois).
3. Naviguer avec la barre latérale ou chercher dans le champ du haut.

### Dossier verrouillé

Sur le web, le dossier verrouillé n'affiche que les éléments **sauvegardés**. Il faut activer « Sauvegarder le dossier verrouillé » dans l'appli Google Photos du téléphone. Google redemande le mot de passe (et la validation en deux étapes) à chaque ouverture : c'est une protection de Google qu'aucune appli ne peut lever, mais avec le mot de passe mémorisé, Carrousel le saisit et le valide tout seul.

### Menu ☰ de Carrousel

- **Ouvrir dans le navigateur** : la page actuelle dans le navigateur par défaut.
- **Ouvrir le dossier Images** : le dossier des téléchargements.
- **Masquer les menus de Google** : active ou désactive le masquage du menu latéral et des boutons de Google (la page se recharge).
- **Préférences** : entrées de la barre latérale, mot de passe Google mémorisé, filtres du vrac et dossiers masqués.
- **Zoom avant / arrière / Taille normale**.
- **Se déconnecter…** : efface toutes les données de Google Photos stockées par Carrousel.
- **À propos de Carrousel**.

## Configuration

Réglages GSettings (schéma `io.gitlab.shogu.Carrousel`) :

| Clé | Type | Défaut | Description |
|---|---|---|---|
| `hide-google-menu` | booléen | `true` | masquer le menu latéral et les boutons de Google Photos |
| `google-sidebar` | texte (JSON) | `""` | dernières entrées et boutons lus sur Google Photos |
| `google-items-visibility` | dictionnaire | `{}` | entrées Google affichées (`true`) ou masquées (`false`) ; absentes = réglage par défaut |
| `excluded-folders` | liste | `[]` | dossiers de photos locales masqués (avec leurs sous-dossiers) |
| `skip-code-repos` | booléen | `true` | ignorer les images des dépôts Git dans le vrac |
| `skip-small-images` | booléen | `true` | ignorer les petites images dans le vrac |
| `offer-password-save` | booléen | `true` | proposer de mémoriser le mot de passe Google après une saisie |
| `zoom-level` | réel | `1.0` | zoom de la page (0,5 à 2,0) |
| `window-width` | entier | `1200` | largeur de la fenêtre |
| `window-height` | entier | `800` | hauteur de la fenêtre |
| `window-maximized` | booléen | `false` | fenêtre maximisée |

```sh
gsettings set io.gitlab.shogu.Carrousel hide-google-menu false
```

### Fichiers de données

| Emplacement | Contenu |
|---|---|
| `~/.local/share/carrousel/` | cookies (`cookies.sqlite`) et données du site |
| `~/.cache/carrousel/` | cache web, index des photos locales |
| `~/.cache/thumbnails/large/` | miniatures (partagées avec Fichiers) |

Supprimer `~/.local/share/carrousel/` et `~/.cache/carrousel/` revient à une déconnexion complète et à une nouvelle indexation des photos locales.

## Dépannage

**Le menu de Google n'est pas masqué ou la barre latérale ne se remplit pas**
Google change régulièrement le code de sa page. Lancer Carrousel avec l'inspecteur web :

```sh
CARROUSEL_INSPECTOR=1 carrousel
```

Clic droit sur le menu de Google, puis « Inspecter l'élément ». Le script à ajuster est `src/carrousel/google_bridge.js`. Sans données de Google, Carrousel affiche une liste de secours (Photos, Explorer, Albums, Partages, Archives, Dossier verrouillé, Corbeille).

**Google refuse la connexion (« navigateur non sécurisé »)**
WebKitGTK est normalement accepté. Si ce n'est plus le cas, définir un identifiant de navigateur (user agent) dans `PhotosView` (`src/carrousel/browser.py`).

**Une photo locale manque**
Vérifier qu'elle n'est pas dans un dossier caché, un dépôt Git ou un dossier masqué, et qu'elle n'est pas trop petite (préférences). Formats pris en charge : JPEG, PNG, WebP, TIFF, GIF, BMP (pas de HEIC). Si elle vient d'arriver dans un dossier qui ne contenait encore aucune photo (hors Images et Téléchargements), <kbd>Ctrl</kbd>+<kbd>R</kbd> pour actualiser.

**« Problème lors de l'édition de la photo »**
L'éditeur intégré de Google Photos repose sur des fonctions graphiques du navigateur que WebKitGTK ne fournit pas comme Google l'attend ; il échoue dans Carrousel. Utiliser le bouton Polaroid, qui ouvre une copie de l'original.

**Le bouton Télécharger ne fait rien**
Carrousel déclenche le téléchargement de Google (bouton, sinon entrée « Télécharger » du menu ⋮). Pour une grosse sélection, Google prépare d'abord l'archive, ce qui peut prendre du temps ; un message prévient si rien n'est arrivé au bout de deux minutes. Réessayer quand la page a fini de charger.

**Un téléchargement n'apparaît pas**
Vérifier le dossier `~/Images` et l'existence du répertoire XDG des images (`xdg-user-dir PICTURES`).

## Structure du dépôt

```
carrousel/
├── PKGBUILD                      empaquetage Arch
├── carrousel.sh                  lanceur installé dans /usr/bin/carrousel
├── data/
│   ├── io.gitlab.shogu.Carrousel.desktop
│   ├── io.gitlab.shogu.Carrousel.gschema.xml
│   └── icons/                    icône couleur + symbolique
└── src/
    ├── main.py                   point d'entrée (nom du processus, lancement)
    └── carrousel/
        ├── __init__.py           identifiant, nom, version
        ├── application.py        Adw.Application, raccourcis, À propos
        ├── window.py             fenêtre, barre latérale, actions, menu
        ├── browser.py            vue WebKit, règles de navigation, téléchargements
        ├── sections.py           entrées Google de la barre latérale, icônes, URL
        ├── google_bridge.js      lecture du menu et des boutons de Google, masquage
        ├── accounts_bridge.js    saisie automatique du mot de passe sur accounts.google.com
        ├── secrets.py            mot de passe dans le trousseau GNOME (libsecret)
        ├── original_photo.js     adresse de l'original de la photo affichée (dernier recours)
        ├── library.py            recherche des photos locales, index, filtres, déplacements
        ├── thumbnails.py         miniatures (cache freedesktop, Pillow)
        ├── localview.py          grille des photos locales, sélection, glisser-déposer
        ├── moves.py              choix du dossier de destination dans Images
        ├── removable.py          photos d'un support externe
        ├── mounts.py             section « Supports externes » (branchement, éjection)
        ├── launchers.py          ouverture dans Polaroid, l'application par défaut, Fichiers
        ├── viewer.py             visionneuse intégrée
        ├── selectionbar.py       barre de sélection native (Google et photos locales)
        ├── icons/                icônes symboliques propres à l'appli (Polaroid, Partager, Infos)
        ├── preferences.py        dialogue des préférences
        └── style.css             styles de la grille et de la barre latérale
```

Le code est installé dans `/usr/lib/carrousel/` (jamais dans `site-packages`) : une mise à jour de Python ne casse pas l'application.

### Lancer depuis les sources

```sh
glib-compile-schemas data/ --targetdir=/tmp/carrousel-schemas
GSETTINGS_SCHEMA_DIR=/tmp/carrousel-schemas python3 src/main.py
```

## Icône

Le magasin rond d'un projecteur de diapositives, dont une diapo sortie montre un paysage. La symbolique reprend le disque avec les fenêtres des diapos découpées et la diapo sortie.

## Historique

- **2.0.1** : la barre latérale ne se remplit plus des albums et catégories que Google ajoute à son menu (masqués par défaut, activables dans les préférences) ; plus de « Paramètres » en double.
- **2.0.0** : export fiable : téléchargement confié à Google (sélection complète, vidéos, dossier verrouillé), archive extraite automatiquement dans un dossier daté d'Images ; photo ouverte téléchargée via le bouton de Google (vidéos comprises).
- **1.9.2** : Télécharger refait : original trouvé aussi dans les images de fond, repli sur le bouton de Google ; sélection téléchargée photo par photo (plus de .zip), message unique à la fin ; alerte si rien ne démarre.
- **1.9.1** : un seul bouton Télécharger dans les barres de la photo et de la sélection Google (celui de Google est retiré, celui de Carrousel télécharge l'original dans Images).
- **1.9.0** : mode confidentialité (bouton et <kbd>Ctrl</kbd>+<kbd>H</kbd>) qui floute toutes les images.
- **1.8.0** : mot de passe Google mémorisé dans le trousseau GNOME, saisi et validé automatiquement (dossier verrouillé) ; page Compte dans les préférences.
- **1.7.0** : supports externes (clés USB, cartes SD, disques) dans la barre latérale, avec éjection ; copie vers le dossier personnel au lieu du déplacement.
- **1.6.3** : « Captures d'écran et enregistrements » raccourci en « Captures d'écran » dans la barre latérale (nom complet en info-bulle).
- **1.6.2** : « Plus d'options » et « Modifier » (éditeur Google, incompatible avec WebKitGTK) retirés de la barre de la photo.
- **1.6.1** : barre de la photo sans les boutons généraux de Google (Aide, Applications, Compte, Autres options) ; étoile Favori pleine ou vide selon l'état de la photo, mise à jour au clic.
- **1.6.0** : barre d'outils native sur les photos Google ouvertes en grand ; barres d'actions dans des `Adw.ToolbarView` ; icônes symboliques Partager et Infos embarquées ; les boutons d'une photo ouverte ne s'ajoutent plus à la barre latérale.
- **1.5.1** : localisation coupée (demandes de position de Google Photos refusées, plus d'indicateur de localisation GNOME).
- **1.5.0** : barres de sélection natives (Google et photos locales) ; copier, déplacer vers, ouvrir avec, corbeille ; clic droit de la page Google refait ; miniatures de taille fixe (une photo seule ne s'étire plus).
- **1.4.0** : bouton Polaroid sur les photos Google (copie temporaire de l'original, ouverte dans Polaroid).
- **1.3.1** : correction du bouton Polaroid invisible quand Polaroid n'a pas l'identifiant `org.gnome.Polaroid` (recherche élargie, bouton toujours présent dans la vue locale).
- **1.3.0** : visionneuse intégrée ; barre latérale en catégories avec entrées masquables (Notifications, Boutique d'impression, Téléchargements de l'application, Aide masquées par défaut) ; préférences des dossiers sur deux niveaux ; icône du bouton Polaroid embarquée dans l'appli (elle s'affichait cassée).
- **1.2.1** : surveillance en direct des dossiers de photos (mise à jour automatique de Images et Vrac) ; « Modifier dans Polaroid » (bouton, <kbd>Ctrl</kbd>+<kbd>E</kbd>, clic droit) avec miniature rafraîchie après retouche ; menu contextuel Ouvrir / Afficher dans Fichiers.
- **1.2.0** : photos locales (Images classées par mois, Vrac par dossier), préférences (filtres, dossiers masqués), déplacement par glisser-déposer avec annulation, envoi vers Google par glisser-déposer.
- **1.1.0** : barre latérale construite à partir du menu de Google, boutons de Google (Créer, Aide, Paramètres, Applications, Compte) dans la barre latérale ; l'entrée « Lieux » fixe est retirée (chaque lieu a sa propre adresse de recherche) ; plus de faux échec de téléchargement sur une page d'erreur.
- **1.0.3** : entrée « Lieux » dans la barre latérale.
- **1.0.2** : masquage du menu latéral de Google Photos (option), inspecteur web via `CARROUSEL_INSPECTOR=1`.
- **1.0.1** : entrée « Dossier verrouillé » dans la barre latérale.
- **1.0.0** : première version.

## Licence

MIT. Google Photos est une marque de Google LLC ; Carrousel n'est ni affilié à Google ni approuvé par Google.
