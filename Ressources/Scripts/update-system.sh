#!/usr/bin/env bash
# update-system.sh – Mise à jour système lancée dans Ptyxis.
#
# Déroulé : vérifie que /boot (ESP) est monté (sinon une MAJ du noyau
# désynchronise l'ESP et ses modules → mode d'urgence), liste les mises à jour
# du dépôt standard (checkupdates) et de l'AUR (pamac-cli) sans sudo, affiche
# les actualités Arch pas encore lues, demande UNE validation, puis seulement
# alors le mot de passe, et lance pacman puis pamac.
# Actualités déjà vues : ~/.local/state/update-system/arch-news-seen.
#
#   • aucun mot de passe tant que la mise à jour n'est pas validée ;
#   • tout échec (listage, montage, upgrade) est signalé et arrête le script :
#     jamais de « système à jour » ou de « ✓ » non vérifiés ;
#   • l'AUR n'est pas lancée si la mise à jour standard a échoué ;
#   • le besoin de redémarrer est détecté de façon fiable (modules du noyau en
#     cours disparus), indépendamment du nom du paquet noyau ;
#   • une notification est envoyée à la fin, quel que soit le résultat.
#
# Présentation façon GNOME/Adwaita : marge commune de 2 espaces, titres en
# casse de phrase et en gras, texte secondaire en gris, palette Adwaita,
# tableaux à coins arrondis, aucune ligne de séparation pleine largeur.
#
# Outils utilisés :
#   – dépôt standard : pacman (autonome, pas besoin du daemon pamac).
#   – AUR            : pamac-cli (nécessite son daemon D-Bus, activé à la
#                      demande — service « static », jamais lancé au boot).
#
# 2026-11-22 : version remplaçant update-shelly.sh (Shelly désinstallé).
# 2026-11-28 : validation avant mot de passe, pacman sans question cachée,
#              total à télécharger, notification finale, refonte de l'affichage.
#
# Ptyxis est lancé avec --standalone : le processus vit aussi longtemps que sa
# fenêtre, donc ce wrappeur attend vraiment la fin de la mise à jour avant de
# nettoyer témoin et fichier temporaire.

set -euo pipefail

flag="${XDG_RUNTIME_DIR:-/tmp}/update-system.running"
self="$(mktemp "${TMPDIR:-/tmp}/update-system.XXXXXX.fish")"

cleanup() {
    rm -f -- "$flag" "$self" 2>/dev/null || true
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP

cat > "$self" <<'FISH'
# ---------------------------------------------------------------
#  Corps du script fish (exécuté dans Ptyxis)
#  Argument : $argv[1] = témoin « en cours »
# ---------------------------------------------------------------
set -g self (status filename)
set -g flag $argv[1]

function __u_cleanup --on-event fish_exit
    rm -f -- $flag $self 2>/dev/null
end

# Palette Adwaita (lisible sur fond sombre comme clair).
set -g BLUE 1c71d8
set -g GREEN 2ec27e
set -g ORANGE e66100
set -g RED e01b24
set -g DIM 77767b

# --- Éléments d'affichage ------------------------------------
# Tout le texte part de la même marge (2 espaces) ; le texte secondaire
# est décalé de 2 espaces de plus et en gris.

# Titre de section : « Dépôts  · 12 paquets ».
function __section -a title detail color
    set -e __bar
    echo
    printf '  '
    set_color --bold $color
    printf '%s' $title
    if test -n "$detail"
        set_color normal
        set_color $DIM
        printf '  ·  %s' $detail
    end
    set_color normal
    echo
    echo
end

# Ligne d'état façon bannière Adwaita : barre colorée à gauche, symbole et
# titre en couleur ; les lignes __detail qui suivent reprennent la barre.
function __status -a symbol color text
    set -g __bar $color
    printf '  '
    set_color $color
    printf '▌ '
    set_color --bold $color
    printf '%s  %s' $symbol $text
    set_color normal
    echo
end

# Texte secondaire (gris), sous une ligne d'état ou dans une section.
function __detail
    for l in $argv
        printf '  '
        if set -q __bar
            set_color $__bar
            printf '▌ '
            set_color normal
            printf '   '
        else
            printf '   '
        end
        set_color $DIM
        printf '%s\n' $l
        set_color normal
    end
end

function __close
    set -e __bar
    echo
    read -P (set_color $DIM)'  Appuie sur Entrée pour fermer'(set_color normal) __ignored
end

# « 1 paquet », « 12 paquets ».
function __count -a n word
    test $n -gt 1; and printf '%d %ss' $n $word; or printf '%d %s' $n $word
end

# Notification de bureau (icône de pamac par CHEMIN ABSOLU : la résolution
# par nom donnait une icône de repli).
function __notify -a urgency body
    command -q notify-send; or return
    notify-send -u $urgency -a 'Mise à jour CachyOS' \
        -i "$HOME/.local/share/icons/hicolor/scalable/apps/pamac-manager.svg" \
        'Mise à jour CachyOS' "$body"
end

# Erreur : 1er argument = titre, suivants = détails ; notifie et quitte.
function __fail
    set -l title $argv[1]
    set -e argv[1]
    echo
    __status '✖' $RED $title
    __detail $argv
    __notify critical $title
    __close
    exit 1
end

# Noms de paquets, que pamac affiche « nom version -> nouvelle » ou « nom » (-q) ;
# les lignes de progression (avec espaces) sont ignorées.
function __names
    for l in $argv
        set l (string trim -- $l)
        if string match -q -r '.+ -> .+' -- $l
            string replace -r '^([^ ]+).*' '$1' -- $l
        else if string match -q -r '^[^ ]+$' -- $l
            echo $l
        end
    end
end

# Taille lisible en unités françaises (o, Ko, Mo, Go), virgule décimale.
function __hrsize -a bytes
    set -l n (math $bytes 2>/dev/null)
    test -n "$n"; or set n 0
    if test $n -lt 1024
        printf '%d o' $n
    else if test $n -lt 1048576
        printf '%s Ko' (math -s1 "$n / 1024" | string replace . ,)
    else if test $n -lt 1073741824
        printf '%s Mo' (math -s1 "$n / 1048576" | string replace . ,)
    else
        printf '%s Go' (math -s1 "$n / 1073741824" | string replace . ,)
    end
end

# Tableau à coins arrondis ; chaque ligne = champs séparés par « | ».
# Colonnes : paquet (gras), versions (gris), taille (bleu), dépôt (gris).
function __table
    set -l headers 'Paquet' 'Version' 'Taille' 'Dépôt'
    set -l w (string length -- $headers)
    for r in $argv
        set -l c (string split '|' -- $r)
        for i in 1 2 3 4
            test (string length -- $c[$i]) -gt $w[$i]; and set w[$i] (string length -- $c[$i])
        end
    end
    set -l bars
    for i in 1 2 3 4
        set -a bars (string repeat -n (math $w[$i] + 2) '─')
    end
    set_color $DIM
    printf '  ╭%s╮\n' (string join '┬' $bars)
    printf '  │'
    for i in 1 2 3 4
        set_color normal
        set_color --bold
        printf ' %s ' (string pad -r -w $w[$i] -- $headers[$i])
        set_color normal
        set_color $DIM
        printf '│'
    end
    echo
    printf '  ├%s┤\n' (string join '┼' $bars)
    set -l colors '' $DIM $BLUE $DIM
    for r in $argv
        set -l c (string split '|' -- $r)
        printf '  │'
        for i in 1 2 3 4
            set_color normal
            # Nom en gras (couleur du texte) ; tailles alignées à droite.
            if test $i -eq 1
                set_color --bold
            else
                set_color $colors[$i]
            end
            if test $i -eq 3
                printf ' %s ' (string pad -w $w[$i] -- $c[$i])
            else
                printf ' %s ' (string pad -r -w $w[$i] -- $c[$i])
            end
            set_color normal
            set_color $DIM
            printf '│'
        end
        echo
    end
    printf '  ╰%s╯\n' (string join '┴' $bars)
    set_color normal
end

# --- En-tête ---------------------------------------------------
# Titre dans une pastille bleue (couleur d'accent Adwaita), date en gris.
echo
printf '  '
set_color --bold --background 3584e4 ffffff
printf ' ↻  Mise à jour du système '
set_color normal
echo
set_color $DIM
printf '  %s\n' (date +'%A %-d %B %Y · %H:%M')
set_color normal

# --- Vérification des outils ------------------------------------
command -q pacman; or __fail 'pacman est introuvable.' 'Impossible de mettre à jour le système.'
command -q pamac; or __fail 'pamac est introuvable.' 'Installe-le : sudo pacman -S pamac-aur'
command -q checkupdates; or __fail 'checkupdates est introuvable.' 'Installe-le : sudo pacman -S pacman-contrib'

# --- /boot : vérification + montage si besoin -----------------
if not mountpoint -q /boot
    echo
    __status '⚠' $ORANGE '/boot n’est pas monté'
    __detail 'Une mise à jour du noyau serait dangereuse. Tentative de montage…'
    if not sudo mount /boot
        if not test -d /usr/lib/modules/(uname -r)
            __fail 'Impossible de monter /boot : mise à jour annulée.' \
                'Les modules du noyau en cours ont disparu (noyau déjà mis à jour).' \
                'Redémarre d’abord, puis relance la mise à jour.'
        else
            __fail 'Impossible de monter /boot : mise à jour annulée.' \
                'Vérifie : journalctl -u boot.mount'
        end
    end
    __status '✔' $GREEN '/boot monté'
end

# --- Listage des mises à jour (sans mot de passe) -------------
echo
set_color $BLUE
printf '  ⋯  '
set_color normal
printf 'Recherche des mises à jour…\n'

# Dépôt standard : checkupdates (pacman-contrib) synchronise une copie
# temporaire des bases, sans sudo. Codes retour : 0 = mises à jour,
# 2 = aucune, autre = erreur.
set -l cu_err (mktemp)
set -l std_upd (checkupdates 2>$cu_err)
set -l st $status
set -l cu_msg (cat $cu_err)
rm -f -- $cu_err
if test $st -ne 0 -a $st -ne 2
    __fail "Impossible de lister les mises à jour des dépôts (code $st)." $cu_msg
end
set -l repo_names (string replace -r '^([^ ]+).*' '$1' -- $std_upd)
set -l std_count (count $std_upd)

# AUR : pamac checkupdates liste dépôt + AUR ; on retire les noms du dépôt.
# Codes retour : 0 = rien, 100 = mises à jour disponibles, autre = erreur.
set -l aur_raw (pamac checkupdates --aur -q 2>/dev/null)
set -l st $status
set -l aur_failed 0
if test $st -ne 0 -a $st -ne 100
    set aur_failed $st
    set aur_raw
end
set -l aur_names
for n in (__names $aur_raw)
    contains -- $n $repo_names; or set -a aur_names $n
end
set -l aur_count (count $aur_names)

# --- Actualités Arch : seulement celles pas encore lues -------
# Marquées « lues » seulement une fois la mise à jour acceptée.
set -l state_dir (set -q XDG_STATE_HOME; and echo $XDG_STATE_HOME; or echo $HOME/.local/state)/update-system
set -l seen_file $state_dir/arch-news-seen
set -l seen
test -r $seen_file; and set seen (cat $seen_file)

set -l news
set -l all_titles
if command -q curl
    set -l feed (curl -s --max-time 10 https://archlinux.org/feeds/news/)
    set all_titles (string match -r '<title>[^<]+</title>' -- $feed \
        | string replace -r '.*<title>(.*)</title>' '$1' \
        | string replace -a '&amp;' '&' | string replace -a '&#39;' "'" \
        | string replace -a '&quot;' '"' | string replace -a '&lt;' '<' \
        | string replace -a '&gt;' '>')
    # La 1ère entrée est le titre du flux.
    test (count $all_titles) -gt 1; and set -e all_titles[1]
    for t in $all_titles
        contains -- $t $seen; or set -a news $t
    end
end

function __mark_news_read -V state_dir -V seen_file -V all_titles
    test (count $all_titles) -gt 0; or return
    mkdir -p $state_dir
    # Le flux ne garde que les ~10 dernières : le fichier ne grossit jamais.
    printf '%s\n' $all_titles > $seen_file
end

# --- Rien à faire ----------------------------------------------
if test $std_count -eq 0 -a $aur_count -eq 0
    __mark_news_read
    echo
    __status '✔' $GREEN 'Système à jour'
    __detail 'Aucune mise à jour à installer.'
    test $aur_failed -ne 0; and __detail "(AUR non vérifiée : pamac a échoué, code $aur_failed.)"
    __notify low 'Système à jour : rien à installer.'
    __close
    exit 0
end

# --- Actualités ------------------------------------------------
if test (count $news) -gt 0
    __section 'Actualités Arch' (__count (count $news) nouvelle) $BLUE
    for t in $news
        printf '  •  %s\n' $t
    end
    echo
    __detail 'Certaines demandent une intervention manuelle : lis-les avant de continuer.' \
        'https://archlinux.org/news/'
end

# --- Dépôts : tableau ------------------------------------------
if test $std_count -gt 0
    # Détails (taille, dépôt) lus dans la copie fraîche des bases
    # synchronisée par checkupdates, sans root, via --print-format.
    set -l cu_db (set -q TMPDIR; and string length -q -- "$TMPDIR"; and echo "$TMPDIR"; or echo /tmp)"/checkup-db-"(id -u)
    set -l info_lines
    test -d "$cu_db"; and set info_lines (pacman --dbpath "$cu_db" -S -u -p --print-format '%n|%s|%r' 2>/dev/null)
    set -l rows
    set -l total_bytes 0
    for l in $std_upd
        set -l f (string split ' ' -- $l)             # nom ancienne -> nouvelle
        set -l name $f[1]
        set -l size ''
        set -l repo ''
        for i in $info_lines
            set -l fld (string split '|' -- $i)
            if test "$fld[1]" = "$name"
                set size (__hrsize $fld[2])
                set repo $fld[3]
                set total_bytes (math $total_bytes + $fld[2])
                break
            end
        end
        set -a rows "$name|$f[2] → $f[4]|$size|$repo"
    end
    __section 'Dépôts' (__count $std_count paquet)' · '(__hrsize $total_bytes)' à télécharger' $BLUE
    __table $rows
end

# --- AUR : liste ------------------------------------------------
if test $aur_count -gt 0
    __section 'AUR' (__count $aur_count paquet) $ORANGE
    for n in $aur_names
        printf '  •  %s\n' $n
    end
else if test $aur_failed -ne 0
    echo
    __status '⚠' $ORANGE 'AUR non vérifiée'
    __detail "pamac a échoué (code $aur_failed) : l’AUR sera ignorée cette fois."
end

# --- Validation unique, AVANT tout mot de passe ---------------
echo
read -l -P '  Lancer la mise à jour ? [O/n] ' rep
if string match -qir '^(n|non|no)$' -- $rep
    echo
    __status '–' $DIM 'Mise à jour annulée'
    __detail 'Aucun mot de passe n’a été demandé.'
    __close
    exit 0
end
__mark_news_read

set -l running_kernel (uname -r)
set -l did_std 0
set -l did_aur 0

if test $std_count -gt 0
    __section 'Installation' 'dépôts' $BLUE
    # Déjà validé : --noconfirm supprime la question de pacman (invisible
    # derrière le filtre). En cas de conflit, pacman garde sa réponse par
    # défaut et s'arrête : l'échec est signalé. Le filtre retire la liste et
    # les tailles natives (déjà dans le tableau) et aligne le reste sur la marge.
    sudo pacman -Syu --noconfirm --color=always | perl -ne '
        my $plain = $_ =~ s/\e\[[0-9;]*m//gr;
        next if $plain =~ /^(Paquets|Packages)\s*\(\d+\)/;
        next if $plain =~ /^(Taille (totale|de mise)|Total (Download|Installed) Size|Net Upgrade Size)/;
        next if $plain =~ /(Procéder à l.installation|Proceed with installation)/;
        next if $plain =~ /^\s*$/;
        print "  $_";
    '
    set -l ps $pipestatus
    if test $ps[1] -ne 0
        __fail 'La mise à jour des dépôts a échoué ou a été interrompue.' \
            'La mise à jour AUR n’a pas été lancée.' \
            'En cas de conflit de paquets, relance à la main : sudo pacman -Syu'
    end
    set did_std 1
end

if test $aur_count -gt 0
    __section 'Installation' 'AUR' $ORANGE
    if not pamac upgrade --aur --no-confirm
        if test $did_std -eq 1
            __fail 'La mise à jour AUR a échoué ou a été interrompue.' \
                'Les dépôts, eux, ont bien été mis à jour.'
        else
            __fail 'La mise à jour AUR a échoué ou a été interrompue.'
        end
    end
    set did_aur 1
end

# --- Verdict final --------------------------------------------
echo
set -l what
test $did_std -eq 1; and set -a what (__count $std_count paquet)' des dépôts'
test $did_aur -eq 1; and set -a what (__count $aur_count paquet)' AUR'
__status '✔' $GREEN 'Mise à jour terminée'
__detail (string join ' et ' $what)' mis à jour.'
# Fiable quel que soit le nom du paquet noyau : si les modules du noyau
# en cours ont disparu, il a été remplacé.
if not test -d /usr/lib/modules/$running_kernel
    echo
    __status '⚠' $ORANGE 'Redémarrage nécessaire'
    __detail 'Le noyau a été mis à jour : redémarrer pour l’utiliser.'
    __notify normal 'Mise à jour terminée. Redémarrer pour utiliser le nouveau noyau.'
else
    __notify low 'Mise à jour terminée.'
end
__close
FISH

# PID du wrappeur dans le témoin : la tuile Quick Settings vérifie qu'il vit
# encore pendant toute la mise à jour (sinon elle repasse au gris après 10 min).
echo $$ > "$flag"

# Fenêtre Ptyxis maximisée, instance autonome : la commande ne rend la main
# qu'à la fermeture de la fenêtre.
ptyxis --standalone --maximize -- fish "$self" "$flag"
