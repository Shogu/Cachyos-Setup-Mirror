# Energie v1.4

Extension GNOME Shell 50 et 51 qui gère l'énergie : réglages automatiques sur secteur et sur batterie, et **Caféine**, qui empêche la mise en veille.

UUID : `energie@ogu`. Anciennement Power Total (`power-total@ogu`).

## Remplace

`power-total@ogu` et `caffeine-idle-inhibitor@localhost`. Ne pas les garder en même temps : deux tuiles Caféine et deux blocages de veille indépendants.

Installation, reprise des réglages et suppression des anciennes extensions : voir le README général, à la racine.

## Caféine

| Déclencheur | Mise en veille | Écran |
|---|---|---|
| Une appli de la liste est ouverte | Bloquée | Peut s'éteindre (réglable) |
| « Sans limite, l'écran peut s'éteindre » (flèche de la tuile) | Bloquée | Peut s'éteindre |
| Une fenêtre est en plein écran | Bloquée | Reste allumé |
| Tuile activée à la main | Bloquée | Reste allumé |

- **Clic sur la tuile** : active sans limite, écran actif, ou coupe. Couper marche aussi quand une appli de la liste est ouverte ; une autre appli de la liste ouverte ensuite relance Caféine.
- **Flèche** : « Sans limite, écran actif » (la tuile affiche « Écran actif »), « Sans limite, l'écran peut s'éteindre » (« Écran auto »), 30 min, 1 h, 2 h (écran actif). Le temps restant s'affiche dans la tuile et dans la barre du haut.
- **Applis** : Préférences > Caféine, bouton +. La liste de départ (Fragments, JDownloader, HandBrake, Grabber, Fret, Nicotine+) est un simple réglage par défaut, modifiable.
- L'activation à la main survit au verrouillage et à la reconnexion.

Non repris de l'ancienne extension : détection des lecteurs multimédias, pause de l'éclairage nocturne, molette sur l'icône, raccourci clavier, durées personnalisées.

## Secteur et batterie

Chaque réglage a son interrupteur, une valeur sur secteur et une sur batterie :

- mode d'énergie ;
- luminosité de l'écran ;
- thème clair ou sombre ;
- rétroéclairage du clavier.

Options : respecter l'économie à batterie faible, couper les animations en mode Économie.

## Après une réinstallation du système

Les réglages ne sont pas dans l'extension. Les exporter de temps en temps dans le dépôt :

```sh
dconf dump /org/gnome/shell/extensions/ > reglages-extensions.txt
```

Puis les recharger **avant** d'activer les extensions :

```sh
dconf load /org/gnome/shell/extensions/ < reglages-extensions.txt
```

## Réglages de Caféine

| Clé | Défaut | Rôle |
|---|---|---|
| `caffeine-enabled` | `true` | Module et tuile |
| `caffeine-apps` | les 6 applis ci-dessus | Applis surveillées (identifiants `.desktop`) |
| `caffeine-fullscreen` | `true` | Se déclenche en plein écran |
| `caffeine-screen-off` | `true` | L'écran peut s'éteindre quand seules des applis bloquent la veille |
| `caffeine-until` | `0` | Activation à la main : `0` non, `-1` sans limite, `-2` sans limite et l'écran peut s'éteindre, sinon heure de fin |

## Fichiers

| Fichier | Rôle |
|---|---|
| `extension.js` | Démarre et arrête chaque module |
| `lib/caffeine/caffeine.js` | Décide quand bloquer la veille |
| `lib/caffeine/automaticReasons.js` | Applis ouvertes et plein écran |
| `lib/caffeine/sessionInhibitor.js` | Demande le blocage à GNOME |
| `lib/caffeine/caffeineIndicator.js` | Tuile et icône |
| `lib/profiles.js`, `lib/policy.js` | Modes d'énergie |
| `lib/appearance.js` | Luminosité, thème, clavier |
| `lib/saverAnimations.js` | Animations en mode Économie |
| `lib/powerState.js`, `lib/dbus.js` | Secteur, batterie, accès aux services |

## Tests

- **Caféine** : testée dans GNOME Shell 51.2 avec un gestionnaire de session simulé (applis, plein écran, durées, préférences).
- **À vérifier sur la machine** : la vraie mise en veille, l'extinction de l'écran pendant un transfert, le capot fermé.
- GNOME 50 : déclaré compatible, Caféine non testée.

## Versions

- **1.4** : la tuile affiche « Écran auto » quand l'écran peut s'éteindre.
- **1.3** : « Sans limite » devient « Sans limite, écran actif ».
- **1.2** : entrée « Sans limite, l'écran peut s'éteindre » dans le menu de Caféine.
- **1.1** : retirés, la protection contre un chargeur insuffisant et la mémorisation du mode choisi à la main.
- **1.0** : Power Total devient Energie. Les réglages de décembre 2026 sont les valeurs par défaut.
- **0.4.0** : Caféine intégrée.
- **0.3.0** : profils par application retirés.
- **0.2.1** : tableau Secteur et batterie dans les préférences.
- **0.2.0** : état actuel, santé de la batterie, animations coupées en mode Économie.

## Origine du code et licences

- Auto Power Profile, dmy3k, GPL-3.0 : https://github.com/dmy3k/auto-power-profile
- Power Switching Manager, José Rui Barros, GPL-2.0-or-later : https://github.com/josbarros/power-switching-manager
- Caffeine, eonpatapon, GPL-2.0-or-later (icônes et principe) : https://github.com/eonpatapon/gnome-shell-extension-caffeine

L'ensemble est distribué sous GPL-3.0. Voir `LICENSE` et `licenses/`.
