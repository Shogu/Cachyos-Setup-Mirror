# Surlignage — couleur de sélection du texte

Extension Vivaldi minimale (manifeste MV3) qui remplace **Stylus** pour la seule chose qui servait : la couleur de surlignage du texte sélectionné.

Elle réinjecte, sur toutes les pages, une règle `::selection` (texte blanc sur fond **`#3584e4`**, l'accent Adwaita) :

```css
::selection {
    color: white !important;
    background-color: #3584e4 !important;
}
```

- Les scripts sont un répertoire : il faut copier le dossier `surlignage/` extrait de `surlignage-1.0.zip` dans `~/.config/vivaldi_css/`, puis le charger depuis `vivaldi://extensions` en mode développeur (**Charger l'extension non empaquetée**).
- Parce que la règle est un simple CSS (`content_scripts`, `run_at: document_start`, `all_frames: true`), elle s'applique sans permission ni script.
- Gerer la couleur de sélection revient ici à modifier `selection.css` dans le dossier chargé, puis recharger l'extension.

Voir aussi [13.5 — Apparence et 13.10 — Surlignage](../../../../docs/13-vivaldi.md#1310--surlignage--couleur-de-sélection-du-texte).
