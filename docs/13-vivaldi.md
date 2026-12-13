# 13 — Vivaldi

[Accueil](../README.md) · [Précédent](12-shell-terminal.md) · [Suivant](14-maintenance.md)

> **Dans ce chapitre :** synchronisation, thème, panneau latéral et extensions du navigateur Vivaldi.

- [13.1 Synchronisation, cache et réglages internes](#131--synchronisation-cache-et-réglages-internes)
- [13.2 Appliquer le thème et les modifications CSS](#132--appliquer-le-thème-et-les-modifications-css)
- [13.3 Configurer le panneau latéral et la recherche Google](#133--configurer-le-panneau-latéral-et-la-recherche-google)
- [13.4 Personnaliser les icônes des extensions](#134--personnaliser-les-icônes-des-extensions)
- [13.5 Installer les extensions et associer les liens magnet](#135--installer-les-extensions-et-associer-les-liens-magnet)
- [13.6 CopierURL — extension Vivaldi pour Grabber](#136--copierurl--extension-vivaldi-pour-grabber)
- [13.7 Perceptron — extension compagnon pour OpenCode](#137--perceptron--extension-compagnon-pour-opencode)
- [13.8 Web Panel Auto Discard — déchargement des panneaux fermés](#138--web-panel-auto-discard--déchargement-des-panneaux-fermés)
- [13.9 Envoyer vers Spectacle — extension Vivaldi pour Spectacle](#139--envoyer-vers-spectacle--extension-vivaldi-pour-spectacle)

## 13.1 — Synchronisation, cache et réglages internes

Commencer par synchroniser les réglages avec le compte Vivaldi, puis utiliser `chrome://settings/system`.

### Lanceur : processus et cache

Ajouter au lanceur les arguments du mémo :

```text
--process-per-site --disk-cache-dir=/run/user/1000/vivaldi-cache
```

Le chemin est personnel : vérifier l'UID avec `id -u` avant d'utiliser `1000`.

### Mot de passe en clair (sans gnome-keyring) avec `--password-store=basic`

Vivaldi utilise par défaut gnome-keyring pour stocker ses mots de passe (identifiants de sites). Si l'on veut éviter de se confronter au trousseau GNOME (chaîne vide refusée, déverrouillage au démarrage, etc.), on peut forcer Vivaldi à régler ses mots de passe en clair dans son profil avec `--password-store=basic`.

**Important : il faut exporter puis réimporter les mots de passe avant**, car le passage au stockage en clair se fera avec des mots de passe vides — un export préalable garantit qu'aucun identifiant n'est perdu lors du basculement.

1. **Exporter les mots de passe** avant de modifier le lanceur :
   - Vivaldi → Paramètres → **Mots de passe** → **Exporter les mots de passe** (ou `vivaldi://settings/passwords`), puis choisir un fichier CSV d'export.
2. **Ajouter `--password-store=basic`** à la ligne `Exec=` du raccourci bureau :
   - Modifier le fichier `.desktop` utilisé pour lancer Vivaldi (ex. `/usr/share/applications/vivaldi-stable.desktop`, ou un raccourci personnel dans `~/.local/share/applications/`) :
     ```ini
     Exec=/usr/bin/vivaldi-stable --process-per-site --disk-cache-dir=/run/user/1000/vivaldi-cache --password-store=basic
     ```
   - Ceci met aussi à jour le lanceur ajouté au Dock.
3. **Lancer Vivaldi** : il doit démarrer sans conflit avec gnome-keyring et utiliser désormais le stockage en clair dans son profil.
4. **Réimporter les mots de passe** depuis le CSV exporté à l'étape 1 :
   - Vivaldi → Paramètres → **Mots de passe** → **Importer**, sélectionner le fichier CSV, puis supprimer ce fichier d'export une fois la vérification faite (il contient les identifiants en clair).

> Ne pas laisser traîner le CSV d'export : il contient les mots de passe en clair. Le stockage `basic` rend ces données lisibles par tout processus ayant accès à ton profil Vivaldi.

### Options expérimentales

Dans `vivaldi://flags`, rechercher et activer les options suivantes **si elles existent dans la version installée** :

- Smooth Scrolling.
- Experimental QUIC.
- GPU rasterization.
- Zero-copy rasterizer.
- Parallel downloading.
- `http-cache-custom-backend`.
- `memory-purge-on-freeze-limit`.
- Split View.

Désactiver **Touch UI Layout** si l'option est disponible. Ces choix sont ceux du mémo, pas des gains de performance mesurés pour chaque version.

### Préchargement et lecture automatique

Ouvrir les réglages système internes, indiqués dans le mémo comme `vivaldi:settings/system` (adresse à essayer : `vivaldi://settings/system`). Régler le préchargement et décocher les options qui le désactivent dans uBlock Origin et LocalCDN si l'objectif est de l'autoriser.

Pour bloquer la lecture automatique YouTube, le parcours indiqué est **Vivaldi → Paramètres → Confidentialité → Permissions des sites → Lecture automatique → Bloquer**.

## 13.2 — Appliquer le thème et les modifications CSS

Appliquer le thème personnalisé disponible dans le dépôt.

Pour les modifications CSS de l'interface :

1. Ouvrir `vivaldi://experiments/`.
2. Activer **Allow for using CSS modifications** si l'option est proposée.
3. Redémarrer Vivaldi.
4. Dans **Paramètres → Apparence → Modifications UI personnalisées**, sélectionner le dossier contenant les fichiers CSS du dépôt.

## 13.3 — Configurer le panneau latéral et la recherche Google

Ajouter Perplexity et [WhatsApp Web](https://web.whatsapp.com/) au panneau latéral. Le mémo conserve [ce retour sur WhatsApp en panneau Web](https://www.reddit.com/r/vivaldibrowser/comments/1m93s3b/does_anyone_know_how_to_open_whatsapp_as_webpanel/).

Ajouter également Raindrop, Discord et Gmail, ainsi que les accès à la traduction, aux commandes rapides d'extension et aux sessions.

### Moteur de recherche Google « noAI »

Créer un moteur de recherche Google noAI en éditant les lignes suivantes :

```
Alias:
n

URL:
https://www.google.com/search?q=%s&udm=14

URL des suggestions:
https://www.google.com/complete/search?client=chrome&q=%s

URL de recherche inversée d'image:
{google:baseSearchByImageURL}upload

Paramètres POST de recherche d'image:
encoded_image={google:imageThumbnail},image_url={google:imageURL},sbisrc={google:imageSearchSource},original_width={google:imageOriginalWidth},original_height={google:imageOriginalHeight},processed_image_dimensions={google:processedImageDimensions}
```

## 13.4 — Personnaliser les icônes des extensions

Le script [fix-vivaldi-extension-icons.sh](../Ressources/Logiciels/Vivaldi/fix-vivaldi-extension-icons.sh) personnalise les icônes de **Raindrop** (nuage Adwaita blanc) et **uBlock Origin classique** (cadre continu quand le filtrage est actif, pointillé et « u » atténué quand il est désactivé). **CopierURL** embarque directement ses propres icônes : le script ne la modifie pas.

### Installation et exécution

1. Vérifier que Vivaldi, Raindrop et uBlock Origin classique sont installés dans le profil par défaut.
2. Installer la conversion SVG si nécessaire : `sudo pacman -S librsvg`
3. Depuis la racine du dépôt, rendre le script exécutable, vérifier sa syntaxe, puis le lancer :

   `chmod +x Ressources/Logiciels/Vivaldi/fix-vivaldi-extension-icons.sh`

   `bash -n Ressources/Logiciels/Vivaldi/fix-vivaldi-extension-icons.sh`

   `bash Ressources/Logiciels/Vivaldi/fix-vivaldi-extension-icons.sh`

4. Redémarrer Vivaldi.

Le script s'arrête si une dépendance, une icône Adwaita ou un fichier cible attendu est absent. Il ne crée pas de sauvegarde des originaux. Une mise à jour de Vivaldi ou d'une extension peut restaurer les icônes d'origine : relancer alors le script.

**Badge uBlock :** le nombre de publicités bloquées est géré séparément de l'image de l'icône et devrait rester disponible. Si l'extension redéfinit dynamiquement son icône, elle peut toutefois remplacer l'image personnalisée.

## 13.5 — Installer les extensions et associer les liens magnet

Les extensions sont regroupées ci-dessous par usage.

### Confidentialité & blocage

- [ublock Origin](https://chromewebstore.google.com/detail/ublock-origin/cjpalhdlnbpafiamejdnhcphjbkeiagm)

- [Rehistoria Auto Delete](https://chromewebstore.google.com/detail/rehistoria-auto-delete-hi/dheibmdojjjhiahbdmcnmbepnaiilloe)

### Téléchargement


### Productivité

- **CopierURL — Grabber** : extension locale documentée en [13.6](#136--copierurl--extension-vivaldi-pour-grabber), qui remplace Tab Copy/Auto Tab Copy pour la copie d’URL et ajoute l’envoi vers Grabber.
- **Perceptron** : extension compagnon qui envoie l’URL de l’onglet ou une sélection de texte vers une nouvelle session dédiée dans Perceptron. Voir [13.7](#137--perceptron--extension-compagnon-pour-opencode).
- **Envoyer vers Spectacle** : extension qui ouvre une vidéo YouTube dans Spectacle à la même position. Voir [13.9](#139--envoyer-vers-spectacle--extension-vivaldi-pour-spectacle).
- [Raindrop](https://chromewebstore.google.com/detail/raindropio/ldgfbffkinooeloadekpmfoklnobpien?pli=1)

### Apparence

- [Stylus](https://chromewebstore.google.com/detail/stylus/clngdbkpkpeebahjckkjfobafhncgmne?hl=fr) pour la couleur de surlignage et insérer :

```
::selection {
    color: white !important;
    background-color: #3584e4 !important;
}
```

### Liens magnet

Associer les liens magnet à Fragments :

```fish
gio mime x-scheme-handler/magnet de.haeckerfelix.Fragments.desktop
```

## 13.6 — CopierURL — extension Vivaldi pour Grabber

**CopierURL** remplace Tab Copy et Auto Tab Copy dans ce setup. L’archive et les icônes sont conservées dans `Ressources/Logiciels/Vivaldi/CopierURL Grabber/`.

Fonctions principales :

- clic sur l’icône ou `Alt` + `Maj` + `G` : copier l’URL de l’onglet actif ;
- `Alt` + `Maj` + `H` : copier les URL de tous les onglets de la fenêtre ;
- menus contextuels pour copier l’URL de l’onglet, les URL des onglets sélectionnés, toutes les URL de la fenêtre et les URL HTTP(S) trouvées dans un texte sélectionné ;
- commandes **Ouvrir … avec Grabber** pour transmettre les URL de liens, onglets, fenêtres, onglets sélectionnés ou médias.

Les URL copiées sont écrites une par ligne dans le presse-papiers. L’envoi à Grabber utilise le protocole `grabber://add` et peut déclencher une confirmation du navigateur pour ouvrir l’application externe.

### Installation

1. **Décompresser l’archive de l’extension CopierURL Grabber**, puis déplacer le dossier extrait vers `~/.config/vivaldi_css/` (créer ce dossier parent s’il n’existe pas). L’extension doit rester dans ce dossier définitif : Vivaldi chargera les fichiers directement depuis celui-ci.
2. Depuis l’emplacement définitif de l’AppImage Grabber, exécuter une fois :

   ```fish
   ./Grabber-0_10_48-x86_64.AppImage --install-desktop
   ```

   Adapter le nom si l’AppImage porte un autre nom. Refaire cette étape uniquement si son chemin change.
3. Ouvrir `vivaldi://extensions`, activer le **mode développeur**, puis choisir **Charger l’extension non empaquetée**.
4. Sélectionner le dossier extrait que tu as déplacé dans `~/.config/vivaldi_css/` (par exemple `~/.config/vivaldi_css/CopierURL Grabber/`).

L’extension utilise les raccourcis et menus contextuels listés ci-dessus. L’envoi vers Grabber passe par le protocole `grabber://add` et peut nécessiter l’autorisation du navigateur pour ouvrir l’application externe.
---

## 13.7 — Perceptron — extension compagnon pour OpenCode

L’extension Vivaldi **Perceptron** permet d’envoyer le contexte de la page consultée vers une **nouvelle session dédiée dans Perceptron** :

- le bouton de la barre d’outils : URL de l’onglet courant (avec la sélection de texte le cas échéant) ;
- le menu contextuel **Analyser la page avec Perceptron** : la page consultée ;
- le menu contextuel **Envoyer la sélection vers Perceptron** : une sélection de texte.

L’archive [vivaldi-perceptron-1.2.zip](../Ressources/Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Perceptron/vivaldi-perceptron-1.2.zip) et sa notice sont regroupées dans [Ressources/Logiciels/Vivaldi/Extensions Vivaldi vibe-coded/Perceptron/](../Ressources/Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Perceptron/README.md). Décompresser l’archive, puis charger le dossier extrait depuis `vivaldi://extensions` en mode développeur.


---

## 13.8 — Web Panel Auto Discard — déchargement des panneaux fermés

**vivaldi-webpanel-auto-discard** décharge automatiquement les web panels Vivaldi restés fermés depuis **deux minutes**, sauf s'ils jouent du son. Le panneau se recharge lorsqu'on le rouvre. Les onglets ordinaires ne sont jamais touchés, même lorsqu'ils affichent le même site.

Le mod s'exécute dans l'interface de Vivaldi (`window.html`, comme un `custom.js`) : c'est là que les web panels sont identifiables par `vivExtData.panelId`. Toutes les cinq secondes, il vérifie si la webview de chaque panneau est affichée et appelle `chrome.tabs.discard()` sur les panneaux masqués depuis le délai configuré.

Un hook pacman réinjecte automatiquement le mod après chaque mise à jour de Vivaldi.

### Installation

Déposer le paquet `vivaldi-webpanel-auto-discard-*.pkg.tar.zst` dans [le dossier Web Panel Auto Discard](../Ressources/Logiciels/Vivaldi/Web%20Panel%20Auto%20Discard/), puis :

```fish
sudo pacman -U ./vivaldi-webpanel-auto-discard-*.pkg.tar.zst
```

Redémarrer Vivaldi après l'installation.

### Modifier le délai

Éditer `/usr/share/vivaldi-webpanel-auto-discard/webpanel-auto-discard.js`, puis adapter la valeur en millisecondes. Deux minutes correspondent à :

```javascript
let delay = 2 * 60 * 1000;
```

Réinjecter ensuite le mod et redémarrer Vivaldi :

```fish
sudo vivaldi-webpanel-auto-discard install
```


### Suivre l'état des web panels

Le script complémentaire [vivaldi-webpanel-status.py](../Ressources/Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Web%20Panel%20Auto%20Discard/Controle_webpanel_hibernate/README.md) affiche l'état de chaque panneau, le temps passé masqué et le délai restant avant déchargement. Le script Python est à ajouter manuellement dans le sous-dossier `Controle_webpanel_hibernate/`. Il nécessite Python 3 et Vivaldi lancé avec `--remote-debugging-port=9222`. **Attention :** tant que ce port est ouvert, tout programme local peut piloter Vivaldi ; fermer puis relancer Vivaldi normalement après le contrôle.

### Vérification et désinstallation

Dans le gestionnaire de tâches de Vivaldi (**Maj+Échap**), un panneau déchargé ne doit plus consommer de mémoire.

Pour retirer le paquet :

```fish
sudo pacman -R vivaldi-webpanel-auto-discard
```

Le [README du paquet](../Ressources/Logiciels/Vivaldi/Web%20Panel%20Auto%20Discard/README.md) reprend ces instructions. Le paquet binaire sera ajouté manuellement au dossier ; il n'est pas présent dans le dépôt pour le moment.


---


## 13.9 — Envoyer vers Spectacle — extension Vivaldi pour Spectacle

L'extension **Envoyer vers Spectacle** ouvre une vidéo YouTube dans **Spectacle** (lecteur natif, mode Rideau) à la même position : moins de processeur et de batterie que le navigateur.

- **Sur YouTube** : un bouton **« Spectacle »** apparaît sous la vidéo ; la vidéo est mise en pause dans le navigateur et reprend dans Spectacle à la position actuelle.
- **Partout** : clic droit sur un lien YouTube (`youtube.com/watch`, `youtu.be/`, `youtube.com/shorts/`, `music.youtube.com`, playlists) → **Ouvrir dans Spectacle**.

L'envoi passe par `spectacle://open?url=…&t=…` : Spectacle démarre ou reçoit l'URL dans sa fenêtre déjà ouverte. L'archive [envoyer-vers-spectacle-1.3.1.zip](../Ressources/Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Envoyer%20vers%20Spectacle/envoyer-vers-spectacle-1.3.1.zip) et sa notice sont regroupées dans [Ressources/Logiciels/Vivaldi/Extensions Vivaldi vibe-coded/Envoyer vers Spectacle/](../Ressources/Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Envoyer%20vers%20Spectacle/README.md). Décompresser l'archive, puis charger le dossier extrait depuis `vivaldi://extensions` en mode développeur (le laisser en place).

Au premier envoi, cocher **« toujours autoriser »** pour `spectacle://`. Nécessite **Spectacle 0.6.1** ou plus récent (voir [11.36 — SPECTACLE](11-applications-vibe-coded.md#1136--spectacle)).

---
[Accueil](../README.md) · [Précédent](12-shell-terminal.md) · [Suivant](14-maintenance.md)
