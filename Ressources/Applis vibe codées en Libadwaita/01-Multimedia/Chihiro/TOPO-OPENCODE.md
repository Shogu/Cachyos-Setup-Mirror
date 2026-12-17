# Topo pour opencode

Tu aides l'utilisatrice à passer de ses anciennes extensions GNOME Shell à cinq nouvelles, puis à mettre à jour la documentation de son dépôt. Réponds en français.

Machine : CachyOS (Arch), GNOME Shell 51, Wayland, shell fish, utilisateur `ogu`. Usage personnel, rien n'est publié.

## Déjà fait

Le code des cinq extensions est terminé, renommé et testé dans un GNOME Shell 51.2 de test, reprise des réglages et de l'historique comprise. Il n'a pas encore tourné sur sa vraie session. Les zips sont dans `paquets/`, le code dans `sources/`.

## Ta mission

1. Installer les nouvelles et désactiver les anciennes : `README.md`, étapes 1 à 4.
2. Après sa reconnexion, activer et vérifier : étape 6.
3. Plus tard, quand elle le demande, supprimer les anciennes : étape 7.
4. Mettre à jour la documentation du dépôt.

`README.md` fait foi pour les commandes et leur ordre. Lis d'abord en entier sa partie « À lire avant de commencer ».

## Règles

- **Arrête-toi après l'étape 4** et demande-lui de fermer sa session. Ne la ferme pas toi-même : elle a peut-être du travail ouvert.
- **N'exécute l'étape 7 que sur sa demande explicite**, une fois ses essais terminés. Aucune suppression avant.
- **Ne supprime jamais UI Management avant d'avoir vérifié que Fenêtres, Topbar et Quick Settings sont toutes les trois à l'état ACTIVE.** Chacune reprend une partie de ses fonctions.
- **Ne laisse jamais une ancienne et sa remplaçante actives ensemble.**
- **Ne modifie pas le code des extensions** pour contourner un problème. Note l'erreur exacte et montre-la-lui.
- **sudo** : donne-lui la commande, elle la lance.
- **Git** : prépare les changements, montre-lui le `git diff`. Pas de commit ni de push sans son accord.
- **Pas de `dconf reset` ni de `rm`** en dehors de ceux écrits dans `README.md`.

## Avant de commencer

Regarde l'état réel : elle a pu installer des versions intermédiaires (Power Total v0.4.0, Fenêtres v1.1, Quick Settings v48 à v50, Widget Topbar v2.5, UI Management v5).

```sh
gnome-shell --version
gnome-extensions list --enabled
ls ~/.local/share/gnome-shell/extensions /usr/share/gnome-shell/extensions
pacman -Q sqlite libgda6
```

Si `~/.local/share/clipboard@ogu` existe déjà, l'étape 4 a sans doute été faite : ne la refais pas, elle remplacerait l'historique récent par l'ancien. Demande-lui.

## Contrôles

Après l'étape 4, avant la déconnexion :

```sh
dconf dump /org/gnome/shell/extensions/energie/
dconf dump /org/gnome/shell/extensions/topbar/
dconf dump /org/gnome/shell/extensions/clipboard/
sqlite3 ~/.local/share/clipboard@ogu/clipboard.db "SELECT count(*) FROM clipboard WHERE content LIKE '%copyous-multiclipboard@shogu%' AND content LIKE 'file://%';"
```

Les trois premiers ne doivent pas être vides. Le dernier doit donner `0`.

Après l'étape 6, pour chacune des cinq :

```sh
gnome-extensions info energie@ogu
journalctl --user -b -o cat /usr/bin/gnome-shell | grep -E "JS ERROR|Quick Settings :|Fenêtres:|Topbar|\[Energie\]|energie@|topbar@|quick-settings@|fenetres@|clipboard@"
```

Attendu : état ACTIVE, la version du tableau de `README.md`, et aucune ligne « Quick Settings : … » dans le journal depuis la dernière connexion. Donne-lui les lignes complètes, sans en résumer la cause.

Quick Settings doit être en **v60** (au moins v51 : la v50 perdait jusqu'à huit fonctions si elle s'activait avant que GNOME ait créé ses tuiles).

Messages sans gravité : `highlight.min.js` introuvable (coloration du code, facultative) et « St.ButtonMask … is deprecated ».

Puis parcours avec elle la liste « À essayer » de `README.md`. Toi, tu ne peux vérifier ni les gestes ni l'affichage.

## Documentation du dépôt

Le dépôt contient la documentation d'installation de son système. Regarde sa structure avant d'écrire et suis ses conventions : chapitres, noms de fichiers, ton. Si tu hésites sur l'emplacement, demande-lui.

À faire :

1. Ajouter les cinq extensions : zips de `paquets/`, code et README de `sources/`.
2. Ajouter la procédure de `README.md`, en gardant ses avertissements ⚠️.
3. Dans le chapitre de réinstallation, remplacer l'ancienne liste d'extensions par les cinq nouvelles. Sur un système neuf, il suffit de les installer, se reconnecter et les activer : ses réglages sont les valeurs par défaut.
4. Ajouter `docs/elements-retires-ui-management-v4.md`. Il date d'avant le renommage : indiquer en tête que les fonctions listées sont maintenant dans Fenêtres, Topbar et Quick Settings, et que la commande `dconf reset` d'UI Management n'a plus d'effet.
5. Chercher les anciens noms et les corriger, ou les ranger dans les archives si le dépôt en a :

```sh
grep -rniE "power.?total|caffeine|widget.?topbar|panel.?corners|ui.?management|drag.?n.?tile|always.?on.?top|session.?keeper|copyous|window.?big.?icon|horizontal.?spacing" .
```

6. Garder dans les archives les zips des anciennes versions, s'ils y sont : c'est le dernier recours.
7. Si un export des réglages est dans le dépôt, le refaire **après** l'étape 7 :

```sh
dconf dump /org/gnome/shell/extensions/ > reglages-extensions.txt
```

Relis cet export avant de l'ajouter : il contient des chemins de dossiers personnels.

## Pamac

Elle s'en occupe elle-même : la ligne `NoExtract` dans `/etc/pacman.conf` et la suppression du dossier `pamac-updates@manjaro.org`. Tu peux le documenter dans le dépôt :

```
NoExtract = usr/share/gnome-shell/extensions/pamac-updates@manjaro.org/*
```

## Compte rendu attendu

À chaque arrêt, une liste numérotée courte : fait, reste à faire, problèmes rencontrés avec le message exact.
