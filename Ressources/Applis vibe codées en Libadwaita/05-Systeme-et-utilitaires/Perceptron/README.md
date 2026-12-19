# Perceptron — interface GNOME pour OpenCode

> **Status : dépréciée.** Perceptron est **remplacée par [OpenCode Desktop](https://opencode.ai)** (paquet officiel `opencode-desktop`, installé séparément). Les archives de ce dossier sont conservées à titre d’historique (dernière version 1.10.2) ; **ne plus l’installer**. L’extension compagnon Vivaldi vit désormais dans [Ressources/Logiciels/Vivaldi/Extensions Vivaldi vibe-coded/Opencode](../../../Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Opencode/README.md) (« Envoyer vers OpenCode »).

**Perceptron** est une interface GTK4/libadwaita pour [OpenCode](https://opencode.ai). L’application démarre `opencode serve`, effectue l’appairage avec `opencode pair`, puis affiche l’interface web d’OpenCode dans une vue **WebKitGTK 6.0**. OpenCode doit être installé séparément et accessible dans le `PATH` : Perceptron fournit une fenêtre GNOME native, tandis que les modèles, les conversations et les sessions restent gérés par OpenCode.

Version fournie : `1.9.7-1` (paquet `perceptron-1.9.7-1-any.pkg.tar.zst` et sources `perceptron-1.9.7-sources.tar.gz`).

## Nouveautés de la 1.9.7

- Navigation interne dans l’interface web d’OpenCode (routeur Solid) sans recharger toute l’interface WebKit : quand OpenCode est déjà chargé, la nouvelle page est poussée dans l’historique (`history.pushState`) puis déclenchée par un évènement `popstate`, au lieu d'un `load_uri` complet.

## Nouveautés de la 1.9.4-2

- Les animations de la page (spinner « occupé », transitions) sont figées quand la fenêtre est cachée (réduite, autre espace de travail, entièrement recouverte) et reprennent au retour : WebKit et GNOME Shell ne redessinent plus d'images invisibles.
- Le PKGBUILD compile les `.pyc` (`python -m compileall`).

## Nouveautés de la 1.7.x

- Démarrage direct sur l’accueil OpenCode (plus de bascule visuelle vers la dernière session).
- Onglets OpenCode redessinés en CSS façon GNOME/Adwaita : pastilles pleine hauteur, survol et onglet actif discrets, croix de fermeture conservée, plus de trait sous la barre.
- Boutons Accueil, Recherche et « + » plats, avec survol Adwaita.
- Outils de développement WebKit activés (clic droit → Inspecter l’élément).

## Dépendances

Dépendances système :

- `python`
- `python-gobject`
- `gtk4`
- `libadwaita`
- `webkitgtk-6.0`

Le binaire `opencode` est indispensable, mais s’installe séparément.

## Installation et lancement

Le paquet Arch compilé est fourni séparément du dépôt de sources. Depuis le dossier contenant le paquet :

```fish
set paquets_perceptron (find . -maxdepth 1 -type f -name 'perceptron*.pkg.tar.zst')
if test (count $paquets_perceptron) -eq 1
    sudo pacman -U "$paquets_perceptron[1]"
else
    echo 'Conserver un seul paquet perceptron*.pkg.tar.zst dans ce dossier.'
end
```

Lancer ensuite Perceptron depuis la grille d’applications GNOME. Vérifier au préalable qu’OpenCode est disponible :

```fish
opencode --version
```

Pour désinstaller :

```fish
sudo pacman -Rns perceptron
```

## Extension compagnon Vivaldi

L’extension compagnon permettant d’envoyer l’URL de l’onglet ou une sélection de texte vers une nouvelle session **OpenCode Desktop** (bouton de la barre d’outils, ou menu contextuel **Analyser la page avec OpenCode** / **Envoyer la sélection vers OpenCode**) est documentée dans [Ressources/Logiciels/Vivaldi/Extensions Vivaldi vibe-coded/Opencode](../../../Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Opencode/README.md).

## Dépannage : génération automatique du titre des sessions

Si OpenCode ne génère plus automatiquement de titre pour les nouvelles sessions, vérifier la configuration dans `~/.config/opencode/opencode.jsonc`. Une ancienne configuration peut encore employer le bloc singulier `agent` ou le champ historique `prompt`, alors que la configuration actuelle attend le bloc `agents` et son entrée `title`.

La configuration du titre doit donc être placée dans `agents.title` (et non dans un ancien bloc `agent`). Le modèle peut être explicitement défini dans cette configuration ; la variable `OPENCODE_TITLE_MODEL` avait également été utilisée pour sélectionner `albert/gpt-oss-120b`.

Cette correction concerne les **nouvelles sessions** : les titres des sessions déjà créées ne sont pas recalculés. Elles peuvent être renommées manuellement avec `Ctrl+R`. Avant toute modification du fichier JSONC, en conserver une copie de sauvegarde et vérifier la syntaxe de la configuration.

## Ressources

L’archive de la variante WebKit est conservée dans ce dossier. Les notes de version et les évolutions du projet sont suivies dans le dépôt de sources.
