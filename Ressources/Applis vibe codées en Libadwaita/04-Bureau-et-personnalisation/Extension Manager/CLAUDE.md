# Extension Manager (fork Ogu)

Fork de https://github.com/mjakeman/extension-manager. Paquet `extension-manager-ogu` **0.7.0.ogu2-1**, x86_64, `provides=extension-manager=0.7.0`, `conflicts=extension-manager`. App id `com.mattjakeman.ExtensionManager` (conservé). Notes du fork installées dans `usr/share/doc/extension-manager-ogu/README-OGU.md`.

## Fichiers du dossier

- `extension-manager-ogu-0.7.0.ogu2-1-x86_64.pkg.tar.zst` : livrable actuel.
- `Extension Manager.zip` : arbre source complet (Meson, `src/`, `po/`, `build-aux/`, avec son propre `CLAUDE.md`).
- `0001-Ogu-fork-…patch` : patch `git am` des ajouts **ogu1 seulement** (catégories). Il ne contient pas les ajouts ogu2 : pour une montée de version amont, regénérer un patch depuis `Extension Manager.zip`.
- `LISEZMOI.md` (notes du fork) + `readme_extension-manager.md` (doc d'installation), alignés sur `0.7.0.ogu2`.

## Fonctions ajoutées

ogu1 :
- Classement local des extensions installées en **7 catégories** : Interface et apparence, Bureau et fenêtres, Barre supérieure et réglages rapides, Productivité, Système et énergie, Multimédia, Autres.
- Détection automatique (`src/exm-categories.c`) : choix manuel, puis UUID connus, puis mots-clés du nom, de la description et de l'UUID, testés dans l'ordre énergie → multimédia → productivité → apparence → fenêtres → barre. Sinon « Autres ».
- Choix manuel mémorisé dans la clé GSettings `extension-categories` (`a{ss}`, UUID → id). Ids : `appearance`, `windows`, `panel`, `productivity`, `power`, `media`, `other`. Ne jamais les renommer (`multimedia` est accepté comme alias de `media`).
- Menu ⋮ (`category_btn`) sur chaque ligne d'extension utilisateur : « Déplacer vers… », action d'état `row.category`, « Catégorie automatique » = `auto` (supprime le choix).
- Une `AdwPreferencesGroup` par catégorie (créée dans `setup_categories`) avec un `GtkCustomFilter`, masquée si vide. Extensions système toujours en dernier. Correctif `exm-search-row.c` (`signal_id` remis à 0, « has no handler with id »).

ogu2 :
- Interrupteur **« Vérifier la compatibilité avec GNOME »** (clé `org.gnome.shell disable-extension-version-validation`, effet à la reconnexion).
- Badge **« Non déclarée pour GNOME 51 »** sur les extensions dont `shell-version` ne cite pas la version courante.
- Bannière après un plantage du Shell ayant désactivé toutes les extensions, avec bouton « Réactiver ».
- **Installer depuis un fichier…** (ZIP, via `gnome-extensions install --force`).
- Catégories repliables (état mémorisé) ; icône puzzle redessinée.

## Technique

- **C**, GTK4/libadwaita ≥ 1.8, json-glib, libsoup3, libxml2, glycin + glycin-gtk4 ; build **Meson + Ninja** (Blueprint).
- Les extensions maison s'appuient sur ce classement : leur `description` contient volontairement un mot-clé (ex. « énergie » → Système et énergie pour Power Total, « Gestion du bureau et des fenêtres » pour UI Management). Garder cette cohérence si les règles changent.
- Testé dans un affichage virtuel avec un faux service D-Bus `org.gnome.Shell.Extensions`. **Pas testé en session GNOME réelle.**
