# 8 — Extensions GNOME

[Accueil](../README.md) · [Précédent](07-gnome-ui.md) · [Suivant](09-nautilus-workflow.md)

> **Dans ce chapitre :** sélection d'extensions GNOME Shell classées par usage (essentielles, productivité, esthétiques, optionnelles, obsolètes).

- [8.1 Validation des versions d'extensions](#81--validation-des-versions-dextensions)
- [8.2 Essentielles](#82--essentielles)
- [8.3 Productivité](#83--productivité)
- [8.4 Esthétiques](#84--esthétiques)
- [8.5 Optionnelles](#85--optionnelles)
- [8.6 Extension maison : Always on top, always on top](#86--extension-maison--always-on-top-always-on-top)
- [8.7 Quick Settings](#87--quick-settings)
- [8.8 Widget Topbar](#88--widget-topbar)
- [8.9 Power Total](#89--power-total)
- [8.10 UI Management](#810--ui-management)
- [8.12 drag-n-tile-split](#812--drag-n-tile-split)
- [8.13 Caffeine Idle Inhibitor](#813--caffeine-idle-inhibitor)
- [8.14 Panel corners rounded](#814--panel-corners-rounded)
- [8.11 Classer les extensions avec Extension Manager](#811--classer-les-extensions-avec-extension-manager)

## 8.1 — Validation des versions d'extensions

En cas de mise à jour de GNOME Shell, le mémo propose de désactiver temporairement la validation des versions plutôt que de modifier chaque `metadata.json` :

```fish
gsettings set org.gnome.shell disable-extension-version-validation true
```

Cela ne rend pas une extension incompatible fonctionnelle ; réactiver la validation une fois les extensions adaptées :

```fish
gsettings set org.gnome.shell disable-extension-version-validation false
```

## 8.2 — Essentielles

Extensions apportant des fonctions d'interface ou de système considérées comme centrales dans ce setup :

- **Quick Settings** — extension maison qui remplace Focus & Boutons et Battery Time Compact — Ogu. Outre les réglages rapides et l'affichage compact de la batterie (autonomie, pourcentage et puissance en watts), elle regroupe des commandes directes pour lancer la mise à jour (Pamac/Pacman), ouvrir Task Manager/Ressources, fermer les applications après confirmation, piloter Dropbox et activer ou régler l'éclairage nocturne. Voir [8.7](#87--quick-settings), [11.17](11-applications-vibe-coded.md#1117--quick-settings) et [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Quick%20Settings/).
- **Widget Topbar** — extension qui remplace Topbar Center Widget et regroupe les widgets de la barre supérieure et du menu de l'horloge, notamment les notes Grimoire, le lecteur Semitone et l'agenda. Voir [8.8](#88--widget-topbar), [11.18](11-applications-vibe-coded.md#1118--widget-topbar) et [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Widget%20Topbar/).
- **UI Management** — extension maison **GNOME 49/50/51**, classée dans **Bureau et fenêtres**. Elle remplace dans ce setup **Just Perfection**, **AutoActivities**, **Hot Edge** et **Quick Close Overview** en ne conservant que les fonctions réellement utilisées. Voir [8.10](#810--ui-management) et [11.21](11-applications-vibe-coded.md#1120--ui-management).
- [Power Total](#89--power-total) — extension maison GNOME 50, catégorie **Système et énergie** : profils secteur/batterie, luminosité, thème et rétroéclairage. Voir [11.20](11-applications-vibe-coded.md#1119--power-total).
- **drag-n-tile-split** — fork corrigé de DragnTile qui permet de mettre deux fenêtres côte à côte en glissant l'une sur l'autre dans la vue d'ensemble, avec redimensionnement lié et séparateur réglable. Voir [8.12](#812--drag-n-tile-split) et [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/drag-n-tile-split/).



## 8.3 — Productivité

- **Caffeine Idle Inhibitor** — fork corrigé de Caffeine (eonpatapon) qui désactive l'économiseur d'écran et la mise en veille automatique, avec appels D-Bus asynchrones et moins d'écritures dconf. Voir [8.13](#813--caffeine-idle-inhibitor) et [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/caffeine-idle-inhibitor/).
- **Chihiro — bascule de lancement dans Quick Settings** : l’extension GNOME Shell `chihiro-quicksettings-launch-toggle@ogu` est intégrée au paquet de l’application. Installer le paquet, se déconnecter puis se reconnecter à GNOME sous Wayland pour que Shell découvre l’extension, puis l’activer :
  ```fish
  sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/01-Multimedia/Chihiro/chihiro-0.9.0-1-any.pkg.tar.zst"
  ```
  Après reconnexion :
  ```fish
  gnome-extensions enable chihiro-quicksettings-launch-toggle@ogu
  ```
  Voir le [README de Chihiro](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Chihiro/README.md).
- **Copyous — fork corrigé pour GNOME 51** : ajoute le **Multi-Paste Picker natif Adwaita**, un sélecteur multi-presse-papiers dans une fenêtre au rendu GNOME/Adwaita, ouvert par **Super+V** (configurable), avec sélection multiple par Ctrl+clic ou Espace, aperçu des images et collage séquentiel (300 ms entre les entrées). Le raccourci peut être désactivé dans les préférences ou le menu contextuel de l’icône ; le dialogue principal historique reste accessible par **Super+Shift+V**. Le menu propose aussi les interrupteurs **Multi-Paste Picker**, **Mode accumule** et **Mode incognito**. Archive fournie : `Ressources/Applis vibe codées en Libadwaita/Extensions GNOME/Copyous/copyous-multiclipboard@shogu-v19.zip` (v19), sources dans `copyous-multiclipboard-sources-mc19.tar.gz`. Installer la dépendance puis l’extension :
  ```fish
  sudo pacman -S --needed libgda6
  gnome-extensions install --force "Ressources/Applis vibe codées en Libadwaita/Extensions GNOME/Copyous/copyous-multiclipboard@shogu-v19.zip"
  gnome-extensions enable copyous-multiclipboard@shogu
  ```
  La copie préparée pour le dépôt ajoute `51` à `shell-version` dans `metadata.json`. Cette correction de métadonnées ne remplace pas un test fonctionnel en session GNOME 51. Voir le [README de Copyous](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Copyous/README.md) pour les détails.
- **Session Keeper** — extension GNOME Shell de productivité qui sauvegarde en continu la session et restaure rapidement les applications, fenêtres, espaces de travail, disposition et états de fenêtres. Version adaptée à GNOME 50, avec restauration multi-fenêtres et options avancées. Voir [Applications Vibe Coded — Session Keeper](11-applications-vibe-coded.md#1116--session-keeper).


## 8.4 — Esthétiques

- **Panel corners rounded** — fork corrigé de Panel corners (aunetx) : coins arrondis noirs de 12 px sous la barre supérieure et aux angles des écrans (GNOME 46 à 51), créés une seule fois et sans réglage. Voir [8.14](#814--panel-corners-rounded) et [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/panel-corners-rounded/).

**Just Perfection n’est plus installée séparément dans ce setup** : les options réellement utilisées ont été reprises dans **UI Management**. Le masquage du bouton Capture d’écran de Quick Settings est désormais intégré à **Quick Settings**.


## 8.5 — Optionnelles : à retirer après réglage

- [Privacy Settings](https://extensions.gnome.org/extension/4491/privacy-settings-menu/) — installer, effectuer les réglages voulus, puis la supprimer une fois cela fait.

## 8.6 — Extension maison : Always on top, always on top

Une icône dans la barre supérieure bascule la fonction native **Toujours au premier plan** de Mutter. Elle suit la fenêtre épinglée, affiche l'icône de son application et propose deux préférences : le raccourci **Super+T** (désactivé par défaut) et la liste des applications à épingler automatiquement dès leur ouverture. **Valise** y figure par défaut. Les fenêtres maximisées ne peuvent pas être épinglées par le bouton. Compatibilité déclarée GNOME Shell 45 à 51 ; les versions 45 à 50 ne sont pas toutes vérifiées. [Détails et captures](11-applications-vibe-coded.md#111--always-on-top-always-on-top).

L'archive v32 attendue est nommée `always-on-top-always-on-top@localhost-v32.zip` et doit être ajoutée au dossier [Always On top Always On Top](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Always%20On%20top%20Always%20On%20Top/) avant installation. Depuis ce dossier :

```fish
gnome-extensions install --force "always-on-top-always-on-top@localhost-v32.zip"
gnome-extensions enable always-on-top-always-on-top@localhost
gnome-extensions prefs always-on-top-always-on-top@localhost
```

Sous Wayland, une déconnexion/reconnexion est obligatoire après installation pour que GNOME Shell recharge le code et les icônes.


## 8.7 — Quick Settings

Extension GNOME Shell maison qui remplace **Focus & Boutons** et **Battery Time Compact — Ogu**. Elle regroupe les personnalisations de Quick Settings, l'affichage compact de la batterie (autonomie, pourcentage et puissance instantanée en watts) et plusieurs commandes système accessibles directement dans le panneau :

- **Mise à jour** : lancement du script de mise à jour configuré (Pamac, dépôts + AUR) ;
- **Task Manager / Ressources** : accès à l'application et aux mesures système ;
- **Fermer les applis** : fermeture des fenêtres sélectionnées après confirmation ;
- **Dropbox** : état du client, dossier synchronisé, derniers fichiers et liens de partage, pause/reprise (par arrêt et relancement du client Linux) ;
- **Éclairage nocturne** : interrupteur marche/arrêt et réglage de la température de couleur.

Quick Settings v37 alimente l'anneau des transferts de la barre du haut avec la progression de la mise à jour système : pendant le script, l'anneau reflète l'avancement de l'installation (fichier `$XDG_RUNTIME_DIR/update-system.progress`) et prend l'icône du système. Depuis la **v40**, l'écart entre les icônes de la zone de droite de la barre du haut passe à **6 px** (au lieu de 12). Voir le [README de Quick Settings](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Quick%20Settings/README.md).

## 8.8 — Widget Topbar

**Widget Topbar 2.4.14** remplace **Topbar Center Widget**. Elle regroupe les notes de Grimoire, le lecteur Semitone, les notifications et le calendrier. La version 2.3 harmonise le rendu des cartes, les tailles typographiques et l’en-tête Notifications ; le thème clair du Shell est également pris en compte. Voir le [README](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Widget%20Topbar/README.md).

## 8.9 — Power Total

**Power Total 0.3.0** fusionne **Auto Power Profile** et **Power Switching Manager** (UUID power-total@ogu). Une page Alimentation unique gère le mode d’énergie, la luminosité, le thème et le clavier rétroéclairé selon l’alimentation. Elle affiche aussi l’état courant, l’origine du choix et la santé de la batterie.

La version 0.3.0 retire volontairement les profils par application et la relance forcée sur le signal lap-detected. Les animations GNOME peuvent être désactivées automatiquement en mode Économie, sans écraser un réglage déjà désactivé manuellement. Voir le [README de Power Total](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Power%20Total/readme_power-total.md).

Après installation et reconnexion à GNOME, désactiver les deux anciennes extensions puis activer Power Total :

~~~fish
gnome-extensions disable auto-power-profile@dmy3k.github.io
gnome-extensions disable power-switching-manager@joseruibarros.com
gnome-extensions enable power-total@ogu
gnome-extensions prefs power-total@ogu
~~~

La validation en session GNOME réelle reste à effectuer.

## 8.10 — UI Management

Extension GNOME Shell maison dédiée à la **gestion du bureau et des fenêtres**, compatible **GNOME Shell 49, 50 et 51** et classée dans **Bureau et fenêtres** par Extension Manager Ogu.

Elle remplace quatre extensions auparavant installées séparément :

- **Just Perfection** — uniquement les options effectivement utilisées dans le setup ;
- **AutoActivities** ;
- **Hot Edge** ;
- **Quick Close Overview** / fermeture rapide d’une fenêtre depuis l’Overview.

Les préférences sont regroupées en quatre pages : **Visibilité**, **Comportement**, **Personnaliser** et **Automatisation**. Les blocs Auto Activities, Hot Edge et Quick Close in Overview restent indépendamment activables.


Voir aussi [Applications Vibe Coded — UI Management](11-applications-vibe-coded.md#1120--ui-management).

## 8.12 — drag-n-tile-split

Fork personnel de **DragnTile** (Z-oops), pour **GNOME 50 et 51**, qui corrige les bugs de l'extension d'origine. Dans la vue d'ensemble, glisser une fenêtre sur la moitié gauche, droite, haute ou basse d'une autre fenêtre les met côte à côte ; redimensionner l'une redimensionne l'autre, et déplacer, maximiser ou fermer l'une défait la paire.

- **Fenêtres liées** : rappeler ou réduire une fenêtre de la paire fait de même avec l'autre ;
- **Séparateur** : poignée réglable entre les deux fenêtres (libre par glisser, fractions 1/2, 2/3 puis 1/3 par clic) ;
- **Aperçu en direct** : vignette animée de la paire dans la vue d'ensemble.

UUID : `drag-n-tile-split@localhost`, version `1.1.0`. Voir le [README](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/drag-n-tile-split/README.md).

## 8.13 — Caffeine Idle Inhibitor

Fork de **Caffeine** (eonpatapon) pour **GNOME 50 et 51** qui désactive l'économiseur d'écran et la mise en veille automatique, avec des correctifs de code : appels D-Bus asynchrones et moins d'écritures dconf. UUID : `caffeine-idle-inhibitor@localhost`. Voir le [README](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/caffeine-idle-inhibitor/README.md).

## 8.14 — Panel corners rounded

Fork corrigé de **Panel corners** (aunetx, GPL-3.0) : coins arrondis noirs de 12 px sous la barre supérieure et aux angles des écrans (GNOME Shell 46 à 51), sans réglage. Les coins sont créés une seule fois (pas de destruction/recréation à chaque changement de moniteur ou de zone de travail), sans allocation hors de la scène, et tous les signaux sont déconnectés dans `disable()`. UUID : `panel-corners-rounded@ogu`. Voir le [README](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/panel-corners-rounded/README.md).

## 8.11 — Classer les extensions avec Extension Manager

Le setup utilise [Extension Manager personnalisé](11-applications-vibe-coded.md#1121--extension-manager), une application GTK4/libadwaita installée avec le paquet `extension-manager-ogu`. L’[installation du paquet local](10-logiciels.md#1013--extension-manager) remplace la version standard.

Dans l’onglet **Installées**, les extensions utilisateur sont regroupées en sept catégories : **Interface et apparence**, **Bureau et fenêtres**, **Barre supérieure et réglages rapides**, **Productivité**, **Système et énergie**, **Multimédia**, **Autres**. Les extensions système restent séparées.

Le classement automatique utilise les UUID connus, puis le nom et la description. Le menu de classement d’une extension permet de choisir une catégorie manuellement ; **Catégorie automatique** rétablit la détection. Les choix manuels sont mémorisés et restent prioritaires. Power Total 0.1.1 est reconnue dans **Système et énergie** grâce à sa description.

Le panneau **Parcourir** conserve le mécanisme de recherche de l’application originelle. Aucun filtre de version GNOME N+1/N−1 n’a été ajouté. L’icône personnalisée Ogu est incluse.

La procédure d’installation du paquet local est décrite dans [10.1.3 — Extension Manager](10-logiciels.md#1013--extension-manager).

---

Pour les extensions qui changent les profils d'alimentation : voir [Optimisations & performance](05-performance-tuning.md#51--coordonner-tuned-les-profils-énergétiques-et-scx).

[Accueil](../README.md) · [Précédent](07-gnome-ui.md) · [Suivant](09-nautilus-workflow.md)
