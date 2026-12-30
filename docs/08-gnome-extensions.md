# 8 — Extensions GNOME

[Accueil](../README.md) · [Précédent](07-gnome-ui.md) · [Suivant](09-nautilus-workflow.md)

> **Dans ce chapitre :** les six extensions maison GNOME Shell (Energie, Topbar, Quick Settings, Fenêtres, Clipboard, Window Visibility), leur installation, leur activation et leur remplacement des anciennes extensions du setup.

- [8.1 Validation des versions d'extensions](#81--validation-des-versions-dextensions)
- [8.2 Les six extensions](#82--les-six-extensions)
- [8.3 Installation neuve](#83--installation-neuve)
- [8.4 Passer des anciennes aux nouvelles](#84--passer-des-anciennes-aux-nouvelles)
- [8.5 Éléments retirés d'UI Management](#85--éléments-retirés-dui-management)
- [8.6 Classer les extensions avec Extension Manager](#86--classer-les-extensions-avec-extension-manager)

## 8.1 — Validation des versions d'extensions

En cas de mise à jour de GNOME Shell, le mémo propose de désactiver temporairement la validation des versions plutôt que de modifier chaque `metadata.json` :

```fish
gsettings set org.gnome.shell disable-extension-version-validation true
```

Cela ne rend pas une extension incompatible fonctionnelle ; réactiver la validation une fois les extensions adaptées :

```fish
gsettings set org.gnome.shell disable-extension-version-validation false
```

## 8.2 — Les six extensions

Décembre 2026. Six extensions remplacent toutes les anciennes. Compatibilité déclarée : GNOME Shell 50 et 51. Testées ensemble dans GNOME 51.2, pas dans GNOME 50.

| Extension | Version | UUID | Zone | Remplace |
|---|---|---|---|---|
| **Energie** | v1.4 | `energie@ogu` | Alimentation, Caféine | Power Total, Caféine (fork) |
| **Topbar** | v1.5 | `topbar@ogu` | Barre du haut, menu de l'horloge | Widget Topbar, Panel corners rounded, UI Management (une partie) |
| **Quick Settings** | v64 | `quick-settings@ogu` | Tuiles, anneau des transferts, menu Réglages | Quick Settings v47 à v52, UI Management (une partie) |
| **Fenêtres** | v1.5 | `fenetres@ogu` | Fenêtres, Tiling, Session, vue d'ensemble | drag-n-tile-split, Always on top, grosse icône, Session Keeper, UI Management (une partie) |
| **Clipboard** | v1.6 | `clipboard@ogu` | Presse-papiers | Copyous (multiclipboard) |
| **Window Visibility** | v1.4 | `window-visibility@ogu` | Cacher / verrouiller des fenêtres (Super+Q) | — |

Chaque extension a son dossier dans [Ressources — Extensions GNOME](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/) : archive d'installation (zip), sources archivées et README. Les descriptions sont dans le [chapitre 11](11-applications-vibe-coded.md#extensions-gnome-shell) : [Energie](11-applications-vibe-coded.md#1145--energie), [Topbar](11-applications-vibe-coded.md#1146--topbar), [Quick Settings](11-applications-vibe-coded.md#1147--quick-settings), [Fenêtres](11-applications-vibe-coded.md#1148--fenêtres), [Clipboard](11-applications-vibe-coded.md#1149--clipboard), [Window Visibility](11-applications-vibe-coded.md#1150--window-visibility).

L'extension **Chihiro — bascule de lancement dans Quick Settings** (`chihiro-quicksettings-launch-toggle@ogu`) est fournie par le paquet de [l'application Chihiro](11-applications-vibe-coded.md#1135--chihiro) et reste active à part. L'extension système `pamac-updates@manjaro.org` est exclue du paquet via `NoExtract` (voir [2 — Allégement système](02-system-cleanup.md#pamac--installation-et-configuration)).

## 8.3 — Installation neuve

Sur un système fraîchement réinstallé, les réglages de décembre 2026 sont les valeurs par défaut : rien d'autre à régler. Installer aussi `libgda6`, pour l'historique du presse-papiers.

Depuis le dossier de chaque extension :

```fish
sudo pacman -S --needed libgda6
gnome-extensions install --force energie-1.4.zip
gnome-extensions install --force topbar-1.5.zip
gnome-extensions install --force quick-settings-64.zip
gnome-extensions install --force fenetres-1.5.zip
gnome-extensions install --force clipboard-1.6.zip
gnome-extensions install --force window-visibility-1.4.zip
```

**Se déconnecter puis se reconnecter à GNOME** — GNOME ne charge pas une nouvelle extension en cours de session. Puis activer :

```fish
gnome-extensions enable energie@ogu
gnome-extensions enable topbar@ogu
gnome-extensions enable quick-settings@ogu
gnome-extensions enable fenetres@ogu
gnome-extensions enable clipboard@ogu
gnome-extensions enable window-visibility@ogu
gnome-extensions list --enabled
```

`gnome-extensions list --enabled` doit montrer les six nouvelles et rien d'autre (sauf Chihiro). À la première connexion, **aucune fenêtre n'est restaurée** : c'est normal, Session part d'un enregistrement neuf et fonctionne dès la connexion suivante.

## 8.4 — Passer des anciennes aux nouvelles

Les anciennes extensions remplacées : Power Total (`power-total@ogu`), Caféine (`caffeine-idle-inhibitor@localhost`), Widget Topbar (`widget-topbar@ogu`), Panel corners rounded (`panel-corners-rounded@ogu`), UI Management (`ui-management@ogu`), drag-n-tile-split (`drag-n-tile-split@localhost`), Always on top, always on top (`always-on-top-always-on-top@localhost`), Overview Window Big Icon (`overview-window-big-icon@localhost`), Session Keeper (`session-keeper@altlinux.org`) et Copyous (`copyous-multiclipboard@shogu`). Leurs dossiers ne sont plus archivés dans le dépôt depuis décembre 2026 : ils restent dans l'historique git et en sauvegarde locale, en dernier recours.

### ⚠️ À lire avant de commencer

1. **Installer les cinq nouvelles avant de supprimer quoi que ce soit.** UI Management est répartie entre Fenêtres, Topbar et Quick Settings : si on la supprime alors qu'il en manque une, on perd les fonctions que celle-ci a reprises.
2. **Ne jamais laisser une ancienne et sa remplaçante actives ensemble.** Sinon : deux tuiles Caféine et deux blocages de veille, deux icônes de premier plan, raccourcis Super+T, Super+V et Super+Z en double, copies enregistrées deux fois, fenêtres restaurées deux fois.
3. **Copier les réglages avant d'effacer les anciens** (étape 4 avant étape 7). L'inverse les perd, sauf sauvegarde.
4. **Désactiver Copyous avant de copier l'historique**, sinon la base peut être copiée en pleine écriture.
5. **Corriger les chemins des images juste après la copie** (dernière commande de l'étape 4). Sinon, les images de l'historique disparaissent quand on supprime l'ancien dossier.
6. **Une déconnexion est obligatoire** entre l'installation et l'activation.
7. **Ne supprimer les anciennes qu'après un jour ou deux d'essai.** Jusque-là, on peut revenir en arrière.

Les commandes fonctionnent dans fish et dans bash. Une erreur « n'existe pas » sur une ancienne extension absente est sans conséquence.

### 1. Sauvegarder

```fish
mkdir -p ~/sauvegarde-extensions
dconf dump /org/gnome/shell/ > ~/sauvegarde-extensions/reglages-shell.txt
cp -a ~/.local/share/gnome-shell/extensions ~/sauvegarde-extensions/
```

### 2. Installer les nouvelles

Depuis le dossier de chaque extension (archives `energie-1.4.zip`, `topbar-1.5.zip`, `quick-settings-64.zip`, `fenetres-1.5.zip`, `clipboard-1.5.zip`) :

```fish
gnome-extensions install --force energie-1.4.zip
gnome-extensions install --force topbar-1.5.zip
gnome-extensions install --force quick-settings-64.zip
gnome-extensions install --force fenetres-1.5.zip
gnome-extensions install --force clipboard-1.5.zip
```

### 3. Désactiver les anciennes

```fish
gnome-extensions disable power-total@ogu
gnome-extensions disable caffeine-idle-inhibitor@localhost
gnome-extensions disable widget-topbar@ogu
gnome-extensions disable panel-corners-rounded@ogu
gnome-extensions disable ui-management@ogu
gnome-extensions disable drag-n-tile-split@localhost
gnome-extensions disable always-on-top-always-on-top@localhost
gnome-extensions disable overview-window-big-icon@localhost
gnome-extensions disable session-keeper@altlinux.org
gnome-extensions disable copyous-multiclipboard@shogu
```

### 4. Reprendre les réglages et l'historique

À faire une seule fois.

```fish
dconf dump /org/gnome/shell/extensions/power-total/ | dconf load /org/gnome/shell/extensions/energie/
dconf dump /org/gnome/shell/extensions/widget-topbar/ | dconf load /org/gnome/shell/extensions/topbar/
dconf dump /org/gnome/shell/extensions/copyous-multiclipboard/ | dconf load /org/gnome/shell/extensions/clipboard/
cp -aT ~/.local/share/copyous-multiclipboard@shogu ~/.local/share/clipboard@ogu
sqlite3 ~/.local/share/clipboard@ogu/clipboard.db "UPDATE clipboard SET content = replace(content, '/copyous-multiclipboard@shogu/', '/clipboard@ogu/') WHERE content LIKE 'file://%/copyous-multiclipboard@shogu/%';"
```

La liste d'applis de Caféine est déjà dans Energie. Quick Settings garde ses réglages, Fenêtres a ceux de décembre 2026 par défaut.

### 5. Fermer la session, la rouvrir

### 6. Activer et vérifier

```fish
gnome-extensions enable energie@ogu
gnome-extensions enable topbar@ogu
gnome-extensions enable quick-settings@ogu
gnome-extensions enable fenetres@ogu
gnome-extensions enable clipboard@ogu
gnome-extensions list --enabled
```

La dernière commande doit montrer les cinq nouvelles et aucune des dix anciennes. La tuile de Chihiro est à part, elle reste.

### 7. Supprimer les anciennes, après un jour ou deux

⚠️ Après cette étape, le retour en arrière passe par la sauvegarde de l'étape 1.

```fish
gnome-extensions uninstall power-total@ogu
gnome-extensions uninstall caffeine-idle-inhibitor@localhost
gnome-extensions uninstall widget-topbar@ogu
gnome-extensions uninstall panel-corners-rounded@ogu
gnome-extensions uninstall ui-management@ogu
gnome-extensions uninstall drag-n-tile-split@localhost
gnome-extensions uninstall always-on-top-always-on-top@localhost
gnome-extensions uninstall overview-window-big-icon@localhost
gnome-extensions uninstall copyous-multiclipboard@shogu
```

> **Session Keeper** (`session-keeper@altlinux.org`) a été posée à la main dans `/usr/share/gnome-shell/extensions/` et n'appartient à aucun paquet pacman : `sudo pacman -R gnome-shell-extension-session-keeper` échoue. Si son dossier est encore présent, le supprimer avec `pkexec rm -rf /usr/share/gnome-shell/extensions/session-keeper@altlinux.org`.

Puis leurs restes. ⚠️ Vérifier d'abord que Super+Z montre bien l'ancien historique avec ses images : la première ligne efface l'original.

```fish
rm -r ~/.local/share/copyous-multiclipboard@shogu
rm -rf ~/.cache/copyous-multiclipboard@shogu
rm -rf ~/.config/org.gnome.shell.extensions.session-keeper
dconf reset -f /org/gnome/shell/extensions/power-total/
dconf reset -f /org/gnome/shell/extensions/caffeine/
dconf reset -f /org/gnome/shell/extensions/widget-topbar/
dconf reset -f /org/gnome/shell/extensions/panel-corners/
dconf reset -f /org/gnome/shell/extensions/status-area-horizontal-spacing/
dconf reset -f /org/gnome/shell/extensions/ui-management/
dconf reset -f /org/gnome/shell/extensions/drag-n-tile-split/
dconf reset -f /org/gnome/shell/extensions/DragnTile/
dconf reset -f /org/gnome/shell/extensions/always-on-top-always-on-top/
dconf reset -f /org/gnome/shell/extensions/session-keeper/
dconf reset -f /org/gnome/shell/extensions/copyous-multiclipboard/
```

⚠️ Ne jamais faire `dconf reset -f /org/gnome/shell/extensions/` sans nom à la fin : cela efface aussi les réglages des nouvelles.

### Revenir en arrière

Avant l'étape 7 : désactiver les cinq nouvelles, réactiver les anciennes, se reconnecter. Quick Settings et Fenêtres ont pris la place de la version précédente du même nom : pour retrouver celle-ci, remettre son dossier depuis `~/sauvegarde-extensions/extensions/`.

## 8.5 — Éléments retirés d'UI Management

Toutes les fonctions de l'ancienne extension **UI Management** ont été reprises par **Fenêtres**, **Topbar** et **Quick Settings** (décembre 2026). La liste détaillée de ce qui a été retiré et de là où chaque fonction est passée est dans [elements-retires-ui-management-v4.md](elements-retires-ui-management-v4.md). Les réglages et interrupteurs correspondants vivent maintenant dans les trois nouvelles extensions.

## 8.6 — Classer les extensions avec Extension Manager

Le setup utilise [Extension Manager personnalisé](11-applications-vibe-coded.md#1121--extension-manager), une application GTK4/libadwaita installée avec le paquet `extension-manager-ogu`. L’[installation du paquet local](10-logiciels.md#1013--extension-manager) remplace la version standard.

Dans l’onglet **Installées**, les extensions utilisateur sont regroupées en sept catégories : **Interface et apparence**, **Bureau et fenêtres**, **Barre supérieure et réglages rapides**, **Productivité**, **Système et énergie**, **Multimédia**, **Autres**. Les extensions système restent séparées.

Le classement automatique utilise les UUID connus, puis le nom et la description. Le menu de classement d’une extension permet de choisir une catégorie manuellement ; **Catégorie automatique** rétablit la détection. Les choix manuels sont mémorisés et restent prioritaires. Energie est reconnue dans **Système et énergie** grâce au mot-clé « énergie » de sa description.

Le panneau **Parcourir** conserve le mécanisme de recherche de l’application originelle. Aucun filtre de version GNOME N+1/N−1 n’a été ajouté. L’icône personnalisée Ogu est incluse.

La procédure d’installation du paquet local est décrite dans [10.1.3 — Extension Manager](10-logiciels.md#1013--extension-manager).

---

Pour les extensions qui changent les profils d'alimentation : voir [Optimisations & performance](05-performance-tuning.md#51--coordonner-tuned-les-profils-énergétiques-et-scx).

[Accueil](../README.md) · [Précédent](07-gnome-ui.md) · [Suivant](09-nautilus-workflow.md)
