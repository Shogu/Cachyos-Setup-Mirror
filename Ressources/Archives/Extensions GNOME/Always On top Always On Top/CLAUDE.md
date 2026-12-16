# Always on top, always on top

Une icône dans la zone d'état de la topbar : clic = `make_above()` / `unmake_above()` sur la fenêtre active (la fonction native « Toujours au premier plan » de Mutter). Icônes d'état `aot-pin-available-symbolic` / `aot-pin-unavailable-symbolic` ; fenêtre épinglée : icône symbolique de l'app (`<icon>-symbolic`, puis icône Adwaita générique pour Ptyxis, Text Editor, Nautilus, Clapper, Grimoire, sinon `application-x-executable-symbolic`). Suit la fenêtre épinglée, pas le focus. `readme_always_on_top_extension_gnome.md` détaille le comportement et l'historique (v31, v32, v38).

## Technique

- ZIP **`always-on-top-always-on-top@localhost-v38.zip`**. UUID `always-on-top-always-on-top@localhost`, version **38**, **`shell-version` 45 → 51** (se charge sous GNOME 51), gettext (`po/`, `locale/fr`).
- Fichiers : `extension.js` (~15 Ko), `autoAbove.js` (épinglage automatique au premier `shown`), `prefs.js` + `prefs/autoAboveGroup.js` + `prefs/appPicker.js` (libadwaita), `stylesheet.css` (classe `aot-indicator`, largeur via `-natural-hpadding` / `-minimum-hpadding`, pas `padding`), icônes embarquées `icons/hicolor/scalable/actions/aot-*-symbolic.svg`. Indicateur basé sur **`SystemIndicator`** (`quickSettings.js`, style natif) depuis la v38.
- Schéma `org.gnome.shell.extensions.always-on-top-always-on-top` : `shortcut-enabled` (Super+T, désactivé par défaut), `aot-toggle-shortcut`, `auto-above-apps` (ids `.desktop`, Valise par défaut).
- Positionnement via `Main.panel._rightBox` (membre privé du Shell) : à revérifier à chaque version majeure de GNOME.
- Fenêtres maximisées, docks, bureau, écran de démarrage : jamais épinglées automatiquement, bouton inactif.
