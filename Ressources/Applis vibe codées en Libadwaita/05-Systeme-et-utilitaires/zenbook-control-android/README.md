# zenbook-control-android

Service utilisateur systemd commandé à distance par l'APK Android **Zenbook**, en Wi-Fi comme en 5G.

## Fonctionnement

- Transport : [ntfy](https://ntfy.sh) (`https://ntfy.sh` par défaut, réglable). Le portable garde une connexion HTTPS
  sortante ouverte sur un sujet de commandes ; l'APK publie dessus et lit l'état sur un sujet d'état.
- Sécurité : clé de 32 octets partagée par QR code. Les noms des sujets sont dérivés de la clé (HMAC-SHA256) ; chaque
  message est chiffré et authentifié en AES-256-GCM. Les messages illisibles, signés avec une autre clé, rejoués ou
  vieux de plus de 2 minutes sont ignorés.
- Actions : D-Bus (ScreenSaver, SessionManager, logind, MPRIS, interface `org.gnome.Shell.Extensions.WindowVisibility`
  de `window-visibility@ogu` ≥ 1.4), `wpctl` pour le son, `gio trash --empty` pour la corbeille.
- Vivaldi : `zenbook-bridge.js`, injecté dans `window.html`, interroge le service en long-polling sur
  `127.0.0.1:47823` (fermer les onglets des espaces listés dans `/etc/zenbook-control-android.conf`, quitter Vivaldi
  par sa commande Quitter, compter les onglets). Repli : fermeture par le Shell si Vivaldi tourne encore 5 s après.

## Commandes

`status`, `lock`, `logout`, `poweroff`, `toggle-hide`, `mute` (bascule ; coupe et met en pause), `close:showtime`,
`close:nautilus`, `close:vivaldi`, `close:fret`, `close:grabber`, `close-dev`, `empty-trash`, `close-all`
(onglets DEV, Vivaldi, applis, corbeille, puis verrouillage).

## Installation

```fish
sudo pacman -U zenbook-control-android-1.0-1-any.pkg.tar.zst
gnome-extensions install --force window-visibility@ogu.shell-extension.zip   # 1.4, avec l'interface D-Bus
zenbook-control-android pair
```

`pair` crée la clé (`~/.config/zenbook-control-android/key`), affiche le QR code et active le service.
Scanner le QR code avec l'appareil photo du téléphone (ouvre l'APK), ou coller le lien affiché dans l'APK.
`zenbook-control-android pair --new` change la clé et désappaire l'ancien téléphone. Redémarrer Vivaldi après
l'installation pour activer le pont.

Journal : `journalctl --user -u zenbook-control-android -f`.

## Réglages facultatifs

`~/.config/zenbook-control-android/config.json` :

```json
{"server": "https://ntfy.sh", "apps": {"fret": "identifiant.de.fret.desktop"}}
```

Sans identifiant, une appli est retrouvée par son nom affiché (Fret, Grabber…).

## Tests

- `test/test_end_to_end.py` : service (bureau simulé) ↔ ntfy ↔ client Java de l'APK ; réponse d'état, messages rejoués,
  falsifiés et périmés ignorés, enchaînement de `close-all`.
- `test/test_vivaldi_bridge.py` : pont Vivaldi sur un Vivaldi jetable (comptage, fermeture des onglets DEV, appel de Quitter).

## Application Android

`Zenbook.apk` est le client Android (packager à partir de `zenbook-apk/` dans l'archive de sources, avec les paquets
`android-sdk-platform-*`, `aapt`, `dalvik-exchange`, `zipalign`, `apksigner` et `build.sh`). Il se jumelle à la clé du
service (« Pairage » depuis le téléphone : scanner le QR code affiché par `zenbook-control-android pair`, ou coller le lien).
