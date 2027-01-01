# Bureau

Icônes, lanceurs, dossiers, apparence du bureau et applications au démarrage, dans une seule appli GTK4/libadwaita.
Paquet, commande et données : `editeur-bureau`. S'appelait **Iconostase** jusqu'à la **0.3.2**, puis **Éditeur Bureau**
en **0.4.0** ; depuis la **0.4.1** le nom affiché est **Bureau**. La **0.4.2** renomme les sauvegardes exportées en
`BACKUP-Bureau-*`.
Application adaptée à GNOME 50/51. Dérivée de Libre Menu Editor ; les réglages d'apparence reprennent des clés de
**GNOME Tweaks** (© 2011 John Stowers, GPL-3.0). Usage strictement personnel.

| Onglet | Contenu |
|---|---|
| Applications | Lanceurs `.desktop`, icône couleur et symbolique |
| Dossiers | Icônes et visibilité des dossiers |
| Apparence | Polices et leur rendu, curseur, icônes, thème GTK3, fond d'écran, barre de titre, collage au clic du milieu |
| Démarrage | Entrées de `~/.config/autostart` et services de `/etc/xdg/autostart` |

Depuis la **0.3.0**, l'appli reprend les réglages relevés dans **GNOME Tweaks** (onglet Apparence) : celui-ci peut donc
être **désinstallé**. La **0.4.0** la renomme **Éditeur Bureau**, lui donne de nouvelles icônes et la masque du lanceur
(`NoDisplay=true`) : elle s'ouvre depuis la roue des Quick Settings, où elle remplace Éditeur dconf/Extensions par
élément bouton scindé des réglages. La **0.4.1** raccourcit le nom affiché en **Bureau**. Dans le menu **Réglages** de
**Quick Settings v66**, **Bureau** est proposé à côté d'Extensions et de Registre (l'éditeur dconf), voir le
[README de Quick Settings](../Extensions%20GNOME/Quick%20Settings/README.md).

## Installation

```sh
sudo pacman -U editeur-bureau-0.4.2-1-any.pkg.tar.zst
```

Dépendances : `python`, `python-gobject`, `gtk4`, `libadwaita`, `gdk-pixbuf2`, `gsettings-desktop-schemas`, `librsvg`.
Le code est installé dans `/usr/lib/editeur-bureau/`, avec un lanceur minimal `/usr/bin/editeur-bureau`.

> **Migration automatique au premier lancement** : l'ancien dossier `~/.local/share/iconostase` est déplacé vers
> `~/.local/share/editeur-bureau`, et un lien `iconostase` reste à sa place pour les dossiers dont l'icône y pointe
> encore. Ne pas déplacer ni supprimer ces données à la main.

## Ce que fait l'appli

### Onglet Applications

Toute l'édition des lanceurs `.desktop` : nom, commentaire, commande, répertoire de travail,
actions, mots-clés, catégories, terminal, visibilité, GPU dédié…

La partie **Apparence** gère les deux icônes d'une appli :

- **Icône couleur** : choisie dans le thème (recherche) ou depuis un fichier SVG/PNG.
- **Icône symbolique** : aperçu en clair et en sombre, choix d'un SVG.

Une icône choisie depuis un fichier est installée dans `~/.local/share/icons/hicolor/` sous le nom du lanceur,
et le lanceur reçoit `Icon=nom` (sans chemin). C'est indispensable : GNOME ne trouve la version symbolique
d'une icône que par son nom (`nom-symbolic`). Un lanceur qui désigne son icône par un chemin affiche un bouton
**Convertir** qui fait cette opération d'un clic.

Si une appli livre des PNG en tailles fixes, Bureau pose aussi des PNG de ton icône dans ces tailles :
sinon GNOME préférerait ceux du paquet.

Les badges de la liste signalent les lanceurs à revoir :

| Badge | Signification |
|---|---|
| triangle orange | icône désignée par un chemin, ou introuvable |
| petite icône grise | pas de version symbolique |

### Onglet Dossiers

- **Mes dossiers** : le bouton **+** ajoute un dossier (créé tout de suite s'il n'existe pas, sous-dossiers compris)
  ou reprend un dossier existant, puis propose une icône. Le menu ⋮ de chaque dossier permet de revenir à
  l'icône d'origine, de cocher « Recréer s'il manque » ou de retirer le dossier de la liste (sans jamais le supprimer).
- **Dossiers masqués** : les dossiers spéciaux (Bureau, Documents, Modèles…) peuvent être renommés avec un point
  devant ; `~/.config/user-dirs.dirs` est mis à jour pour que les applis continuent de les trouver.
- **Tout réappliquer** : recrée les dossiers manquants, remet leurs icônes et masque les dossiers prévus.

Les icônes passent par l'attribut `metadata::custom-icon` de GVfs, celui que lit Fichiers.

### Onglet Apparence (reprend GNOME Tweaks)

Polices (interface, documents, monospace) et leur rendu (échelle, antialiasing, hinting), curseur, thème des
icônes, thème GTK3, fond d'écran, barre de titre et collage au clic du milieu. Les boutons **Réinitialiser** et
**Enregistrer** en bas appliquent ou annulent en bloc. Les réglages relevés sont exportés dans la sauvegarde du bureau.

### Onglet Démarrage

Entrées de `~/.config/autostart` et services de `/etc/xdg/autostart`. Une entrée est désactivée par
`Hidden=true` dans son fichier : c'est la clé que lit systemd, qui lance les entrées.

### Menu principal

| Entrée | Rôle |
|---|---|
| Exporter des icônes à redessiner… | ZIP des icônes cochées (celles à revoir le sont d'office), renommées avec l'identifiant du lanceur, plus un `inventaire.tsv` |
| Importer des icônes redessinées… | Reprend un ZIP de `nom.svg` / `nom-symbolic.svg` : installe les icônes et corrige `Icon=` des lanceurs concernés |
| Lanceurs orphelins… | Lanceurs dont la commande n'existe plus : masquer, ou supprimer pour les lanceurs faits main |
| Annuler la dernière modification | Revient en arrière, jusqu'aux 20 derniers changements |
| Exporter la sauvegarde… / Importer une sauvegarde… | Archive(s) pour une réinstallation |

Le menu ⋮ d'un lanceur propose aussi **Exporter l'icône…** pour une seule appli.

Un point sur le bouton de menu rappelle que des modifications n'ont pas encore été exportées.

## Circuit de refonte d'icônes

1. **Exporter des icônes à redessiner…** : on récupère `icones-a-redessiner-AAAA-MM-JJ.zip`.
2. On redessine les icônes en gardant les noms de fichiers (`com.ogu.Grabber.svg`, `com.ogu.Grabber-symbolic.svg`…).
3. **Importer des icônes redessinées…** avec le ZIP retourné : tout est installé et les lanceurs sont corrigés.
   Une fausse manipulation s'annule depuis le message qui s'affiche ou depuis le menu.

### Kit d'icônes des dossiers Dropbox

Le sous-dossier [Backup icones](Backup%20icones/) conserve le kit autonome `icones-dossiers-kit_dropbox.zip` (65 icônes
et le script `poser-icones.sh`) ainsi que le script seul `icones-dossiers-kit_dropbox.sh` (identique, pour lecture).

Pour l'utiliser :

1. Fermer Bureau.
2. Décompresser le kit pour obtenir le script et les icônes :
   ```sh
   mkdir -p /tmp/kit-icones && unzip -o icones-dossiers-kit_dropbox.zip -d /tmp/kit-icones
   bash /tmp/kit-icones/poser-icones.sh
   nautilus -q
   ```
   (Ou, sans décompacter : `bash icones-dossiers-kit_dropbox.sh` depuis le dossier qui contient le kit.)

Le script copie les SVG dans `~/.local/share/editeur-bureau/dossiers/`, pose les icônes sur les dossiers Dropbox prévus
(séances, séquences, cartes, matières, classes et dossiers administratifs), puis attribue automatiquement une icône
aux sous-dossiers reconnus sous `Dropbox/LYCEE` et `Dropbox/Dropboxable`. Il actualise aussi `dossiers.json` pour que
l'appli reprenne ces icônes dans ses prochaines sauvegardes.

Le script cible une arborescence précise sous `~/Dropbox` : les dossiers absents sont signalés et ignorés, à
l'exception des répertoires annuels `Dropboxable` qu'il crée. Pour le classement automatique des sous-dossiers, il
laisse intactes les icônes personnalisées qui ne proviennent pas de ce kit. Il peut être relancé. Fichiers peut
nécessiter un redémarrage de Nautilus pour rafraîchir l'affichage.

## Sauvegardes

Deux archives séparées, un seul « Importer une sauvegarde… » qui reconnaît laquelle c'est. Deux sauvegardes sont
rangées dans le sous-dossier [Backup icones](Backup%20icones/) (exportées depuis Bureau 0.4.2) :

- `BACKUP-Bureau-icones-2027-01-01.tar.gz` : icônes, lanceurs, dossiers.
- `BACKUP-Bureau-Réglages-2027-01-01.tar.gz` : réglages d'apparence modifiés, entrées de démarrage, scripts qu'elles
  lancent et fond d'écran quand ils sont dans le dossier personnel. Les thèmes installés par paquet n'y sont pas.

Les archives **Iconostase** de version antérieure restent **importables** par l'appli. À l'import, un résumé
s'affiche avant de restaurer. Les dossiers Dropbox gardent « Recréer s'il manque » désactivé pour ne pas devancer le
client Dropbox.

## Où sont les données

| Emplacement | Contenu |
|---|---|
| `~/.local/share/icons/hicolor/` | icônes installées (thème utilisateur) |
| `~/.local/share/applications/` | lanceurs modifiés ou faits main |
| `~/.local/share/editeur-bureau/icones/` | collection des icônes sources |
| `~/.local/share/editeur-bureau/dossiers/`, `dossiers.json` | icônes et plan des dossiers |
| `~/.local/share/editeur-bureau/historique/` | instantanés pour « Annuler » |
| `~/.local/share/editeur-bureau/backups/` | copies de sauvegarde des lanceurs |
| `~/.local/share/editeur-bureau/origines/` | icônes d'origine |
| `~/.local/share/editeur-bureau/config.json` | réglages de la fenêtre |

Les réglages d'**Apparence** tiennent dans les clés GSettings correspondantes (polices, curseur, thème, fond d'écran, barre de titre), comme celles de GNOME Tweaks.

## Développement

```
main.py                    point d'entrée (gettext, nom du processus, migration au démarrage)
editeur_bureau/
  application.py           fenêtre, menus, export/import, annulation
  base_application.py      Adw.Application, chemins, thème d'icônes
  settings_page.py         page d'édition d'un lanceur
  appearance_page.py       onglet Apparence (clés de GNOME Tweaks)
  startup_page.py          onglet Démarrage (autostart)
  desktop_entry.py         lecture/écriture des .desktop
  desktop_settings.py      clés d'apparence reprises de GNOME Tweaks
  autostart.py             entrées de démarrage
  icon_store.py            pose des icônes couleur et symbolique
  icon_batch.py            export/import d'icônes en lot
  history.py               instantanés et annulation
  folder_icons.py          icônes, création et masquage des dossiers
  folders_page.py          onglet Dossiers
  backup.py                sauvegarde complète
  data_migration.py        migration des données depuis iconostase (premier lancement)
  orphans_dialog.py, icons_export_dialog.py
  filters.py, launcher_updates.py, text_editor.py, debug_log.py
  core/                    échappement Exec=, évènements, config, surveillance de fichiers
  widgets/                 lignes, liste, navigateur d'icônes, menus
po/fr.po                   traduction française (compilée dans locale/fr/LC_MESSAGES/editeur_bureau.mo)
build_pkg.sh               construit le paquet pacman sans makepkg (gettext, bsdtar, zstd)
convertir_pyz.py           convertit les anciens exports icones-ogu et dossiers-ogu en sauvegarde
```

Après une modification de `po/fr.po` :

```sh
msgfmt -o locale/fr/LC_MESSAGES/editeur_bureau.mo po/fr.po
```

Code écrit selon les règles GNOME (EGO / gjs.guide) : une seule version cible, pas de vérifications défensives,
pas d'appels shell évitables (seul `gtk-update-icon-cache` reste, faute d'API).

## Versions

- **0.4.2** : sauvegardes exportées renommées `BACKUP-Bureau-{icones|Réglages}-DATE.tar.gz` (au lieu d'`editeur-*`).
- **0.4.1** : nom affiché « Bureau » (raccourci d'Éditeur Bureau).
- **0.4.0** : renommée Éditeur Bureau, nouvelles icônes, masquée du lanceur, migration automatique des données
  d'iconostase.
- **0.3.2** : interrupteur « Coller avec le clic du milieu », inclus dans l'export du bureau.
- **0.3.0** : onglets Apparence et Démarrage (GNOME Tweaks désinstallable), export séparé icônes / bureau,
  boutons Réinitialiser et Enregistrer en bas.

## Licence

GPL-3.0-or-later (mentions de copyright d'origine : © 2022 Free Software Foundation,
© 2011 John Stowers et contributeurs pour les clés d'apparence de GNOME Tweaks).
