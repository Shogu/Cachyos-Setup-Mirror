# Power Total

Fusion d'**Auto Power Profile** (dmy3k) et **Power Switching Manager** (joseruibarros) : modes d'énergie distincts secteur/batterie, mémorisation optionnelle des changements manuels, économie à batterie faible, protection chargeur insuffisant, état courant et santé de la batterie, luminosité, thème clair/sombre, rétroéclairage clavier, animations GNOME coupées en mode Économie. Modules activables séparément.

## Technique

- ZIP **`Power_Total-0.3.0.zip`**. UUID `power-total@ogu`, version **6** / `version-name` **0.3.0**, **`shell-version` `["50", "51"]`**, session-modes `user` + `unlock-dialog`.
- `extension.js` + `lib/` : `profiles.js`, `powerState.js`, `policy.js`, `appearance.js`, `saverAnimations.js`, `dbus.js` (interface **power-profiles-daemon**, servie ici par tuned-ppd). `prefs.js` + `prefs/powerTable.js` (tableau Secteur et batterie) + `prefs/statusGroup.js`, libadwaita en français, bouton **Importer** des anciens réglages.
- **Retirés volontairement en 0.3.0** : page Applications / profils par application (`performanceAppTracker.js` n'existe plus) et relance sur lap-detected. Ne pas les réintroduire sans demande.
- Le ZIP 0.3.0 ne contient plus de tests (`tests/`, `package.json`) : vérifier au minimum avec `node --check` et `glib-compile-schemas --strict`.
- N'installe aucun daemon, ne touche pas à SCX. Voir `docs/05-performance-tuning.md` §5.1 pour la coordination TuneD/SCX.
- Non testée en session GNOME réelle. La description doit garder le mot « énergie » (catégorie Système et énergie).
