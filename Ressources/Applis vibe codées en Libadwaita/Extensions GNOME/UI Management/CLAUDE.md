# UI Management

Extension maison « Gestion du bureau et des fenêtres » qui remplace **Just Perfection** (options utilisées seulement), **AutoActivities**, **Hot Edge** et **Quick Close Overview** (clic milieu pour fermer dans la vue d'ensemble). Préférences en 4 pages : Visibilité, Comportement, Personnaliser, Automatisation ; Auto Activities, Hot Edge et Quick Close activables séparément.

## Technique

- UUID **`ui-management@ogu`**, version **3**, **`shell-version` 49, 50, 51**, schéma `org.gnome.shell.extensions.ui-management`.
- Deux ZIP au contenu équivalent (même `metadata.json`) : `UI-Management-3.zip` (nom versionné, à privilégier) et `UI Management.zip`. Ne garder qu'un seul des deux à la prochaine version.
- `extension.js` + `lib/` : `API.js`, `Manager.js`, `AutoActivitiesManager.js`, `HotEdgeManager.js`, `QuickCloseManager.js` ; `prefs.js`, `stylesheet.css`.
- Le readme cite bien `UI-Management-3.zip` (commande d'installation incluse).
- La description doit contenir « Gestion du bureau et des fenêtres » (catégorie Extension Manager Ogu).
- Périmètre : ne pas y fusionner Focus & Boutons, Power Total, Session Keeper, qui restent séparées.
