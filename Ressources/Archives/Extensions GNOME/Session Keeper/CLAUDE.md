# Session Keeper

Adaptation de Session Keeper 1.0.6 (ALT Linux), nom affiché « Gestionnaire de session » : sauvegarde continue (événementielle, sans polling) et restauration rapide des applications, fenêtres, géométries, espaces de travail, écrans et états de fenêtres. Restauration dès `startup-complete`, lancement légèrement échelonné.

## Technique

- Paquet Arch : **`gnome-shell-extension-session-keeper-1.3.1-2-any.pkg.tar.zst`** (installe dans `usr/share/gnome-shell/extensions/` + schéma système). **UUID upstream conservé** `session-keeper@altlinux.org`, version **126**, **`shell-version` `["50", "51"]`**, gettext `session-keeper`, schéma `org.gnome.shell.extensions.session-keeper`.
- `extension.js` + `services/sessionManager.js` (~45 Ko, cœur), `services/notificationService.js`, `models/sessionModes.js` + `models/window.js`, `ui/sessionOnClose.js`, `ui/quickToggle.js` (bouton des réglages rapides), `ui/prefs/generalPage.js` + `appPicker.js` + `debugPage.js`, `utils/` (sessionStore — écriture atomique, permissions privées ; bootTracker ; loginSessionTracker ; log), `assets/style.css`.
- `sources.zip` : sources de l'extension (`sources/…`), sans PKGBUILD ; vérifier qu'elles correspondent au paquet avant de reconstruire.
- API natives uniquement : GNOME Shell, GJS, Mutter, Gio, GLib. Flush synchrone à la fermeture propre de session.
- Limite : le contenu interne des apps (onglets, documents) n'est restauré que si l'app le gère elle-même.
- Catégorie Extension Manager : la description est désormais en français et ne contient plus « productivity » ; vérifier la catégorie automatique obtenue (probablement Bureau et fenêtres via « fenêtres ») ou fixer un choix manuel.
