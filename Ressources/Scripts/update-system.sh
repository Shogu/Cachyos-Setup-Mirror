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
# 2026-12-07 : cadres Adwaita, message /boot, recherches en parallèle (Pac-Man),
#              paquets sensibles en tête, crochets pacman repliés, espace disque,
#              .pacnew, durée, journal (10 derniers), verrou db.lck.
# 2026-12-09 : tableau des dépôts complet (plus de « … et N autres paquets »).
# 2026-12-10 : avancement écrit dans $XDG_RUNTIME_DIR/update-system.progress (fraction,
#              titre, détail) pour l'anneau des transferts de l'extension Quick Settings.
# 2026-12-12 : Pac-Man animé pendant « Récupération des paquets » (le filtre lit désormais la
#              sortie de pacman en continu, par blocs, au lieu de ligne par ligne).
#              Barres Pac-Man : recherche (estimation + coches), téléchargement (avancement réel
#              mesuré dans le cache de pacman), installation (paquet n sur N).
# 2026-12-22 : si le noyau est mis à jour, rappel de lancer tpm-check APRÈS le redémarrage
#              (la fonction teste le noyau en cours : avant le redémarrage, elle ne voit rien).
#
# Ptyxis est lancé avec --standalone : le processus vit aussi longtemps que sa
# fenêtre, donc ce wrappeur attend vraiment la fin de la mise à jour avant de
# nettoyer témoin et fichier temporaire.

set -euo pipefail

flag="${XDG_RUNTIME_DIR:-/tmp}/update-system.running"
progress="${XDG_RUNTIME_DIR:-/tmp}/update-system.progress"
pkgs="${XDG_RUNTIME_DIR:-/tmp}/update-system.pkgs"

# Déjà lancé : on ne touche surtout pas au témoin de l'instance en cours.
if [ -f "$flag" ] && kill -0 "$(cat "$flag")" 2>/dev/null; then
    notify-send -u low -a 'Mise à jour CachyOS' 'Mise à jour CachyOS' 'Une mise à jour est déjà en cours.' || true
    exit 0
fi

self="$(mktemp "${TMPDIR:-/tmp}/update-system.XXXXXX.fish")"

cleanup() {
    rm -f -- "$flag" "$progress" "$progress.tmp" "$pkgs" "$self" 2>/dev/null || true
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
set -g progress_file (set -q XDG_RUNTIME_DIR; and echo $XDG_RUNTIME_DIR; or echo /tmp)/update-system.progress
# Liste « fichier|octets » des paquets à télécharger (lue par le filtre pour mesurer l'avancement
# réel dans le cache de pacman) et premier dossier de cache.
set -g pkgs_file (set -q XDG_RUNTIME_DIR; and echo $XDG_RUNTIME_DIR; or echo /tmp)/update-system.pkgs
set -g cache_dir (pacman-conf CacheDir 2>/dev/null | head -n 1)

function __u_cleanup --on-event fish_exit
    rm -f -- $flag $progress_file $progress_file.tmp $pkgs_file $self 2>/dev/null
end

# Avancement pour l'anneau des transferts de Quick Settings : fraction (0-1, ou « - » si
# inconnue), titre, détail. Écrit puis renommé d'un coup : l'extension ne lit jamais un
# fichier à moitié écrit.
function __progress -a fraction title detail
    printf '%s\n%s\n%s\n' $fraction $title "$detail" >$progress_file.tmp
    and mv -f -- $progress_file.tmp $progress_file
end

# Palette Adwaita (lisible sur fond sombre comme clair).
set -g BLUE 1c71d8
set -g GREEN 2ec27e
set -g ORANGE e66100
set -g RED e01b24
set -g PURPLE c061cb
set -g DIM 9a9996

# Largeur des cadres : celle de la fenêtre, bornée.
set -q COLUMNS; or set COLUMNS 80
set -g __W (math "min(max($COLUMNS - 6, 60), 110)")

# --- Éléments d'affichage ------------------------------------
# Chaque section est un cadre arrondi coloré, symbole et titre incrustés dans le
# bord haut, une ligne vide entre les cadres.

function __fg -a color text
    set_color --bold $color
    printf '%s' $text
    set_color normal
end

function __bold -a text
    set_color --bold
    printf '%s' $text
    set_color normal
end

# Cadre : __card couleur titre ligne… (lignes déjà colorées si besoin).
function __card -a color title
    set -e argv[1..2]
    set -l tl (string length --visible -- $title)
    set -l inner $__W
    test (math $tl + 3) -gt $inner; and set inner (math $tl + 3)
    for l in $argv
        set -l n (string length --visible -- "$l")
        test $n -gt $inner; and set inner $n
    end
    echo
    set_color $color
    printf '  ╭─ '
    set_color --bold
    printf '%s' $title
    set_color normal
    set_color $color
    printf ' %s╮\n' (string repeat -n (math $inner - $tl - 1) '─')
    for l in $argv
        set -l n (string length --visible -- "$l")
        set_color $color
        printf '  │ '
        set_color normal
        printf '%s%s' $l (string repeat -n (math $inner - $n) ' ')
        set_color $color
        printf ' │\n'
    end
    set_color $color
    printf '  ╰%s╯\n' (string repeat -n (math $inner + 2) '─')
    set_color normal
end

# Cadre d'information : __note couleur symbole titre ligne… (lignes en gris).
function __note -a color symbol title
    set -e argv[1..3]
    set -l rows
    for l in $argv
        set -a rows (__fg $DIM "$l")
    end
    __card $color "$symbol  $title" $rows
end

# Cadre ouvert pour une sortie en direct (pacman, pamac) : seul le bord gauche
# est tracé, ligne par ligne, par le filtre.
function __open -a color title
    echo
    set_color $color
    printf '  ╭─ '
    set_color --bold
    printf '%s' $title
    set_color normal
    set_color $color
    printf ' %s\n' (string repeat -n (math $__W - (string length --visible -- $title)) '─')
    set_color normal
end

function __shut -a color
    set_color $color
    printf '  ╰%s\n' (string repeat -n (math $__W + 3) '─')
    set_color normal
end

function __close
    echo
    read -P (set_color --bold $DIM)'  Appuie sur Entrée pour fermer'(set_color normal) __ignored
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
    __note $RED '✖' $title $argv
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

# Lignes du tableau des dépôts ; chaque entrée = champs séparés par « | ».
# Colonnes : paquet (gras), versions (gris), taille (bleu, à droite), dépôt (gris).
function __table_lines
    set -l headers '  Paquet' 'Version' 'Taille' 'Dépôt'
    set -l w (string length -- $headers)
    for r in $argv
        set -l c (string split '|' -- $r)
        set -l nl (math (string length -- "$c[1]") + 2)
        test $nl -gt $w[1]; and set w[1] $nl
        for i in 2 3 4
            test (string length -- "$c[$i]") -gt $w[$i]; and set w[$i] (string length -- "$c[$i]")
        end
    end
    set -l h (__fg $DIM (string pad -r -w $w[1] -- $headers[1])) \
        (__fg $DIM (string pad -r -w $w[2] -- $headers[2])) \
        (__fg $DIM (string pad -w $w[3] -- $headers[3])) \
        (__fg $DIM (string pad -r -w $w[4] -- $headers[4]))
    string join '   ' $h
    __fg $DIM (string repeat -n (math $w[1] + $w[2] + $w[3] + $w[4] + 9) '─')
    echo
    for r in $argv
        set -l c (string split '|' -- $r)
        set -l name (string pad -r -w (math $w[1] - 2) -- "$c[1]")
        set -l ncol
        if test "$c[5]" = '!'
            set ncol (set_color --bold $ORANGE)"⚠ $name"(set_color normal)
        else
            set ncol (__bold "  $name")
        end
        set -l vcol $DIM
        test "$c[6]" = M; and set vcol $ORANGE
        set -l p $ncol \
            (__fg $vcol (string pad -r -w $w[2] -- "$c[2]")) \
            (__fg $BLUE (string pad -w $w[3] -- "$c[3]")) \
            (__fg $DIM (string pad -r -w $w[4] -- "$c[4]"))
        string join '   ' $p
    end
end

# Pac-Man (clin d'œil à ILoveCandy) pendant la recherche : une ligne de Pac-Man, puis une ligne
# par recherche (dépôts, AUR, actualités) avec une coche à droite. Position = estimation calée sur
# la durée de la dernière recherche, jamais en arrière et jamais devant une recherche non terminée.
# Une recherche est terminée quand son fichier de statut n'est plus vide (et non plus selon le
# processus, qui peut rester visible après sa fin). Usage : __search_bar secondes
# (globaux : __sp_status, __sp_names). Écrit la durée mesurée dans $__sp_elapsed.
function __search_bar -a expected
    set -l n (count $__sp_names)
    set -l width 20
    set -l t0 (date +%s.%N)
    set -l prev 0
    set -l frame 0
    set -l first 1
    printf '\e[?25l'
    while true
        set -l done 0
        for i in (seq $n)
            test -s $__sp_status[$i]; and set done (math $done + 1)
        end
        set -l el (math (date +%s.%N) - $t0)
        set -l lo (math "$done / $n")
        set -l hi 1
        test $done -lt $n; and set hi (math "($done + 1) / $n - 0.03")
        set -l pos (math "min(max($el / $expected, $lo), max($hi, $lo))")
        test $done -ge $n; and set pos 1
        set pos (math "max($pos, $prev)")
        set prev $pos
        set -l idx (math --scale=0 "round($pos * ($width - 1))")
        set -l mouth ' C'
        test (math $frame % 2) -eq 1; and set mouth ' c'
        set -l left (string repeat -n $idx '  ')
        set -l right (string repeat -n (math $width - $idx - 1) ' o')
        # Redessin du bloc : on remonte à sa 1re ligne, puis chaque ligne est réécrite entière.
        test $first -eq 0; and printf '\e[%dA' (math $n + 1)
        set first 0
        printf '\r\e[K  %s[%s%s%s%s%s ]\n' (set_color --bold $DIM) "$left" (set_color --bold f5c211) "$mouth" (set_color normal)(set_color --bold $DIM)"$right"(set_color normal)
        for i in (seq $n)
            set -l name (string pad -w 12 -- $__sp_names[$i])
            if test -s $__sp_status[$i]
                printf '\r\e[K    %s  %s\n' (__fg $GREEN "$name") (__fg $GREEN '✔')
            else
                printf '\r\e[K    %s  %s\n' (__fg $DIM "$name") (__fg $DIM '…')
            end
        end
        if test $done -ge $n
            set -g __sp_elapsed $el
            break
        end
        set frame (math $frame + 1)
        sleep 0.1
    end
    printf '\e[?25h'
end

# --- En-tête ---------------------------------------------------
# Titre dans une pastille bleue (couleur d'accent Adwaita), date en gris.
echo
printf '  '
set_color --bold --background 3584e4 ffffff
printf ' ▲  Mise à jour du système '
set_color normal
echo
set_color --bold $DIM
printf '  %s\n' (date +'%A %-d %B %Y · %H:%M')
set_color normal

# --- Vérification des outils ------------------------------------
command -q pacman; or __fail 'pacman est introuvable.' 'Impossible de mettre à jour le système.'
command -q pamac; or __fail 'pamac est introuvable.' 'Installe-le : sudo pacman -S pamac-aur'
command -q checkupdates; or __fail 'checkupdates est introuvable.' 'Installe-le : sudo pacman -S pacman-contrib'

# --- Listage des mises à jour (sans mot de passe) -------------
if test -e /var/lib/pacman/db.lck
    __fail 'pacman est déjà en cours d’utilisation.' \
        'Un autre gestionnaire de paquets tourne, ou a été interrompu.' \
        'Si aucun ne tourne : sudo rm /var/lib/pacman/db.lck'
end

# Les trois recherches (dépôts, AUR, actualités Arch) tournent en parallèle :
# l'attente est celle de la plus lente. checkupdates (pacman-contrib)
# synchronise une copie temporaire des bases, sans sudo ; codes retour : 0 =
# mises à jour, 2 = aucune, autre = erreur. pamac : 0 = rien, 100 = mises à
# jour disponibles, autre = erreur.
echo
set -l cu_out (mktemp)
set -l cu_err (mktemp)
set -l cu_st (mktemp)
set -l au_out (mktemp)
set -l au_st (mktemp)
set -l feed_out (mktemp)
set -l feed_st (mktemp)
# Vrais processus (sh -c) : un bloc fish « begin … end & » ne tourne pas en
# arrière-plan dans un script. Chaque recherche écrit son code de retour dans
# un fichier de statut : c'est ce fichier qui dit qu'elle est terminée.
set -g __sp_names actualités dépôts AUR
set -g __sp_status $feed_st $cu_st $au_st
sh -c 'checkupdates >"$1" 2>"$2"; echo $? >"$3"' sh $cu_out $cu_err $cu_st &
sh -c 'pamac checkupdates --aur -q >"$1" 2>/dev/null; echo $? >"$2"' sh $au_out $au_st &
if command -q curl
    sh -c 'curl -s --max-time 10 https://archlinux.org/feeds/news/ >"$1"; echo $? >"$2"' sh $feed_out $feed_st &
else
    echo 127 >$feed_st
end
# Durée de la dernière recherche (secondes), bornée ; sert à caler Pac-Man.
set -l sd (set -q XDG_STATE_HOME; and echo $XDG_STATE_HOME; or echo $HOME/.local/state)/update-system
set -l expected 6
if test -r $sd/search-duration
    set -l saved (head -n 1 $sd/search-duration)
    string match -qr '^[0-9]+(\.[0-9]+)?$' -- $saved; and set expected $saved
end
set expected (math "min(max($expected, 2), 60)")
__search_bar $expected
rm -f -- $feed_st
mkdir -p $sd
printf '%s\n' (math -s2 "($expected + $__sp_elapsed) / 2") >$sd/search-duration

set -l st (cat $cu_st)
set -l std_upd (cat $cu_out)
set -l cu_msg (cat $cu_err)
set -l au_code (cat $au_st)
set -l aur_raw (cat $au_out)
rm -f -- $cu_out $cu_err $cu_st $au_out $au_st
if test $st -ne 0 -a $st -ne 2
    rm -f -- $feed_out
    __fail "Impossible de lister les mises à jour des dépôts (code $st)." $cu_msg
end
set -l repo_names (string replace -r '^([^ ]+).*' '$1' -- $std_upd)
set -l std_count (count $std_upd)

# AUR : pamac checkupdates liste dépôt + AUR ; on retire les noms du dépôt.
set -l aur_failed 0
if test $au_code -ne 0 -a $au_code -ne 100
    set aur_failed $au_code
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
if test -s $feed_out
    set -l feed (cat $feed_out)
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

rm -f -- $feed_out

function __mark_news_read -V state_dir -V seen_file -V all_titles
    test (count $all_titles) -gt 0; or return
    mkdir -p $state_dir
    # Le flux ne garde que les ~10 dernières : le fichier ne grossit jamais.
    printf '%s\n' $all_titles > $seen_file
end

# --- Rien à faire ----------------------------------------------
if test $std_count -eq 0 -a $aur_count -eq 0
    __mark_news_read
    set -l lines 'Aucune mise à jour à installer.'
    test $aur_failed -ne 0; and set -a lines "(AUR non vérifiée : pamac a échoué, code $aur_failed.)"
    __note $GREEN '✔' 'Système à jour' $lines
    __notify low 'Système à jour : rien à installer.'
    __close
    exit 0
end

# --- Actualités ------------------------------------------------
if test (count $news) -gt 0
    set -l rows
    for t in $news
        set -a rows (__fg $PURPLE '•  ')"$t"
    end
    set -a rows '' (__fg $DIM 'Certaines demandent une intervention manuelle : lis-les avant de continuer.') \
        (__fg $DIM 'https://archlinux.org/news/')
    __card $PURPLE '≡  Actualités Arch · '(__count (count $news) nouvelle) $rows
end

# --- Dépôts : tableau ------------------------------------------
# Paquets sensibles (noyau, tuned, systemd…) en tête et marqués ⚠, le reste par
# taille décroissante, tous affichés ; version majeure qui change en orange.
set -l total_bytes 0
set -l kernel 0
if test $std_count -gt 0
    # Détails (taille, dépôt) lus dans la copie fraîche des bases
    # synchronisée par checkupdates, sans root, via --print-format.
    set -l cu_db (set -q TMPDIR; and string length -q -- "$TMPDIR"; and echo "$TMPDIR"; or echo /tmp)"/checkup-db-"(id -u)
    set -l info_lines
    test -d "$cu_db"; and set info_lines (pacman --dbpath "$cu_db" -S -u -p --print-format '%n|%s|%r' 2>/dev/null)
    test -d "$cu_db"; and pacman --dbpath "$cu_db" -S -u -p --print-format '%f|%s' 2>/dev/null >$pkgs_file
    set -l sensitive '^(linux|linux-(cachyos|lts|zen)[^ ]*|tuned[^ ]*|systemd[^ ]*|glibc|mesa|nvidia[^ ]*|limine[^ ]*|mkinitcpio[^ ]*|pacman|gnome-shell|mutter)$'
    set -l items
    for l in $std_upd
        set -l f (string split ' ' -- $l)             # nom ancienne -> nouvelle
        set -l name $f[1]
        set -l bytes 0
        set -l size ''
        set -l repo ''
        for i in $info_lines
            set -l fld (string split '|' -- $i)
            if test "$fld[1]" = "$name"
                set bytes $fld[2]
                set size (__hrsize $bytes)
                set repo $fld[3]
                set total_bytes (math $total_bytes + $bytes)
                break
            end
        end
        set -l key 1
        set -l sens ''
        if string match -qr $sensitive -- $name
            set key 0
            set sens '!'
        end
        if string match -qr '^(linux|linux-(cachyos|lts|zen)[^ ]*)$' -- $name
            string match -qr -- '-headers$' $name; or set kernel 1
        end
        set -l major ''
        set -l old_major (string replace -r '^([0-9]+:)?([0-9]+).*' '$2' -- $f[2])
        set -l new_major (string replace -r '^([0-9]+:)?([0-9]+).*' '$2' -- $f[4])
        test "$old_major" != "$new_major"; and set major M
        set -a items (printf '%d|%012d|%s|%s → %s|%s|%s|%s|%s' $key $bytes $name $f[2] $f[4] "$size" "$repo" "$sens" "$major")
    end
    set -l all (printf '%s\n' $items | sort -t '|' -k1,1n -k2,2nr | string replace -r '^[^|]*\|[^|]*\|' '')
    set -l tbl (__table_lines $all)
    set -l title '▤  Dépôts · '(__count $std_count paquet)' · '(__hrsize $total_bytes)' à télécharger'
    test $kernel -eq 1; and set title "$title · noyau inclus"
    __card $BLUE $title $tbl
end

# --- AUR : liste ------------------------------------------------
if test $aur_count -gt 0
    set -l rows
    for n in $aur_names
        set -a rows (__fg $ORANGE '•  ')"$n"
    end
    __card $ORANGE '◈  AUR · '(__count $aur_count paquet) $rows
else if test $aur_failed -ne 0
    __note $ORANGE '⚠' 'AUR non vérifiée' "pamac a échoué (code $aur_failed) : l’AUR sera ignorée cette fois."
end

# --- Place disponible sur / ---------------------------------------
set -l root_free (df --output=avail -B1 / | tail -n 1 | string trim)
if test $root_free -lt 3221225472
    __note $ORANGE '⚠' 'Peu de place sur /' 'Moins de 3 Go libres : fais de la place avant de continuer.'
end

# --- /boot : seulement si un noyau est mis à jour -------------------
# Le crochet pacman 00-boot-mounted bloque de toute façon la transaction si
# /boot n'est pas monté ; ici on le monte avant, au lieu d'échouer en pleine
# installation. Le montage demande sudo : il a lieu après la validation.
set -l boot_to_mount 0
if test $kernel -eq 1
    if mountpoint -q /boot
        set -l boot_free (df --output=avail -B1 /boot | tail -n 1 | string trim)
        set -l lines 'Espace libre : '(__hrsize $boot_free)
        set -l color $GREEN
        set -l symbol '▣'
        set -l title '/boot est monté : installation du noyau en toute sécurité'
        if test $boot_free -lt 209715200
            set color $ORANGE
            set symbol '⚠'
            set title '/boot est monté, mais presque plein'
            set -a lines 'Moins de 200 Mo libres : fais de la place avant d’installer le noyau.'
        end
        if not test -f /etc/pacman.d/hooks/00-boot-mounted.hook; and not test -f /usr/share/libalpm/hooks/00-boot-mounted.hook
            set -a lines 'Crochet 00-boot-mounted absent : aucune protection supplémentaire.'
        end
        __note $color $symbol $title $lines
    else
        set boot_to_mount 1
        __note $ORANGE '⚠' '/boot n’est pas monté' 'Il sera monté après ta validation, avant l’installation du noyau.'
    end
end

# --- Validation unique, AVANT tout mot de passe ---------------
set -l parts
test $std_count -gt 0; and set -a parts (__count $std_count paquet)' des dépôts'
test $aur_count -gt 0; and set -a parts (__count $aur_count paquet)' AUR'
test $std_count -gt 0; and set -a parts (__hrsize $total_bytes)' à télécharger'
test $kernel -eq 1; and set -a parts 'noyau inclus'
echo
printf '  '
__fg $DIM (string join ' · ' $parts)
echo
echo
read -l -P (set_color --bold)'  Lancer la mise à jour ? '(set_color normal)(set_color --bold $DIM)'[O/n] '(set_color normal) rep
if string match -qir '^(n|non|no)$' -- $rep
    __note $DIM '–' 'Mise à jour annulée' 'Aucun mot de passe n’a été demandé.'
    __close
    exit 0
end
__mark_news_read

set -l running_kernel (uname -r)
set -l t0 (date +%s)
set -l log_dir $state_dir/logs
mkdir -p $log_dir
set -l log_file $log_dir/(date +%Y-%m-%d_%H%M).log
# Les 10 derniers journaux sont gardés : les plus anciens sont supprimés ici.
for f in (find $log_dir -maxdepth 1 -name '*.log' -printf '%T@ %p\n' | sort -rn | tail -n +10 | string replace -r '^\S+ ' '')
    rm -f -- $f
end
printf 'Mise à jour du %s\n\n%s\n\n' (date) (string join \n $std_upd) >$log_file
set -l pacnew_before (count (find /etc -name '*.pacnew' 2>/dev/null))
set -l did_std 0
set -l did_aur 0

# Mot de passe demandé ici, avant d'ouvrir le cadre d'installation.
echo
sudo -v; or __fail 'Mot de passe refusé : mise à jour annulée.'

if test $boot_to_mount -eq 1
    if not sudo mount /boot
        if not test -d /usr/lib/modules/$running_kernel
            __fail 'Impossible de monter /boot : mise à jour annulée.' \
                'Les modules du noyau en cours ont disparu (noyau déjà mis à jour).' \
                'Redémarre d’abord, puis relance la mise à jour.'
        else
            __fail 'Impossible de monter /boot : mise à jour annulée.' \
                'Vérifie : journalctl -u boot.mount'
        end
    end
    __note $GREEN '▣' '/boot monté : installation du noyau en toute sécurité' \
        'Espace libre : '(__hrsize (df --output=avail -B1 /boot | tail -n 1 | string trim))
end

if test $std_count -gt 0
    __open $BLUE '▼  Installation · dépôts'
    # Déjà validé : --noconfirm supprime la question de pacman (invisible
    # derrière le filtre). En cas de conflit, pacman garde sa réponse par
    # défaut et s'arrête : l'échec est signalé. Le filtre trace le bord gauche
    # du cadre, retire la liste et les tailles natives (déjà dans le tableau),
    # regroupe les crochets sous leur titre et colore erreurs et avertissements.
    sudo pacman -Syu --noconfirm --color=always 2>&1 | tee -a $log_file | env UPD_PKGS=$pkgs_file UPD_CACHE=$cache_dir UPD_COLS=$COLUMNS perl -e '
        sub progress {
            my ($f, $t, $d) = @_;
            open(my $fh, ">", "$pf.tmp") or return;
            print $fh "$f\n$t\n$d\n";
            close $fh;
            rename("$pf.tmp", $pf);
        }
        BEGIN {
            $bar = "  \e[38;2;28;113;216m│\e[0m ";
            $pf = ($ENV{XDG_RUNTIME_DIR} || "/tmp") . "/update-system.progress";
            progress("-", "Préparation", "");
            $cache = $ENV{UPD_CACHE} || "";
            $cache =~ s{/+$}{};
            $cols = $ENV{UPD_COLS} || 80;
            $cols = 40 if $cols < 40;
        }
        # Largeur visible d’une chaîne (sans codes couleur).
        sub vlen { my $s = shift; $s =~ s/\e\[[0-9;]*m//g; return length $s; }
        # Ligne plus large que le terminal : découpée aux espaces, chaque morceau garde la barre.
        sub out_line {
            my ($prefix, $cont, $text) = @_;
            my $room = $cols - vlen($prefix) - 1;
            return print("$prefix$text\n") if vlen($text) <= $room;
            my $plain = $text =~ s/\e\[[0-9;]*m//gr;
            my $first = 1;
            while (length($plain) > $room) {
                my $cut = rindex(substr($plain, 0, $room + 1), " ");
                $cut = $room if $cut < 1;
                my $piece = substr($plain, 0, $cut);
                $plain = substr($plain, $cut);
                $plain =~ s/^\s+//;
                print(($first ? $prefix : $cont) . $piece . "\n");
                $first = 0;
            }
            print(($first ? $prefix : $cont) . $plain . "\n");
        }
        sub flush_hook {
            return unless defined $desc;
            my $text = join("", @buf);
            if ($desc =~ /sensibles/i) {
                print "$bar\e[1;38;2;154;153;150m▸\e[0m $desc\n";
                for (@buf) { my $t = $_; chomp $t; out_line("$bar   ", "$bar   ", $t); }
            } elsif ($text =~ /(erreur|error|échec|fail|avertissement|warning)/i) {
                print "$bar\e[1;31m▸ $desc ✖\e[0m\n";
                for (@buf) { my $t = $_; chomp $t; out_line("$bar   ", "$bar   ", $t); }
            } else {
                print "$bar\e[1;38;2;154;153;150m▸ $desc\e[0m \e[32m✔\e[0m\n";
            }
            undef $desc;
            @buf = ();
        }
        END { flush_hook(); }
        # Une ligne de pacman. Les « next » quittent le bloc nu : ils jouent le rôle de « return ».
        sub handle {
        local $_ = shift;
        {
        my $plain = $_ =~ s/\e\[[0-9;]*m//gr;
        stop_anim() if $anim && $amode eq "dl" && $plain =~ /^\s*\(\s*\d+\s*\/\s*\d+\)/;
        # Récapitulatif de pacman : taille totale à télécharger (base de la barre de téléchargement).
        if ($plain =~ /^(?:Taille totale du téléchargement|Total Download Size)\s*:\s*([0-9]+(?:[.,][0-9]+)?)\s*(B|o|KiB|Ko|MiB|Mo|GiB|Go)/i) {
            my ($num, $unit) = ($1, lc $2);
            my %m = (b => 1, o => 1, kib => 1024, ko => 1024, mib => 1048576, mo => 1048576, gib => 1073741824, go => 1073741824);
            $num =~ s/,/./;
            $total_dl = int($num * $m{$unit});
        }
        if ($skip) {
            $skip = 0 if $plain =~ /^\s*$/;
            next;
        }
        if ($plain =~ /^(Paquets?|Packages?)\s*\(\d+\)/) { $skip = 1; next; }
        next if $plain =~ /^(Taille (totale|de mise)|Total (Download|Installed) Size|Net Upgrade Size)/;
        next if $plain =~ /(Procéder à l.{1,3}installation|Proceed with installation)/;
        next if $plain =~ /^\s*$/;
        chomp $plain;
        if ($plain =~ /^::\s*(.*?)\s*$/) {
            flush_hook();
            my $t = $1;
            $hooks = ($t =~ /(crochets|hooks)/i) ? 1 : 0;
            stop_anim();
            if (!$hooks) {
                if ($t =~ /(récupération|retrieving)/i) { start_anim("dl"); }
                elsif ($t =~ /(traitement|processing)/i) { start_anim("inst"); }
            }
            if ($hooks) {
                ($t =~ /post/i) ? progress("1", "Finalisation", "") : progress("-", "Préparation", "");
            } elsif ($t =~ /(récupération|retrieving)/i) {
                progress("-", "Téléchargement", "");
            } elsif ($t =~ /(traitement|processing)/i) {
                progress("0", "Installation", "");
            }
            if ($hooks) {
                $t = ($t =~ /post/i) ? "Crochets pacman · après l’installation" : "Crochets pacman · avant l’installation";
            }
            print "$bar\n" if $n++;
            print "$bar\e[1;38;2;98;160;234m●  $t\e[0m\n";
            next;
        }
        if (!$hooks && $plain =~ /^\s*\(\s*(\d+)\s*\/\s*(\d+)\)\s+(?:mise à niveau|installation|réinstallation|suppression|rétrogradation|upgrading|installing|reinstalling|removing|downgrading)\s+(?:de\s+|of\s+)?(\S+)/i) {
            progress(sprintf("%.4f", $1 / $2), "Installation", $3);
            if ($amode eq "inst") { $inst_n = $1; $inst_N = $2; $inst_name = $3; }
        }
        if ($hooks) {
            if ($plain =~ /^\(\s*\d+\/\s*\d+\)\s+(.*)$/) { flush_hook(); $desc = $1; next; }
            if (defined $desc) { push @buf, $_; next; }
        }
        if ($plain =~ /^(erreur|error)\s*:/i) { out_line($bar, "$bar   ", "\e[1;31m$plain\e[0m"); next; }
        if ($plain =~ /^(avertissement|warning)\s*:/i) { out_line($bar, "$bar   ", "\e[1;33m$plain\e[0m"); next; }
        my $t = $_; chomp $t;
        out_line($bar, "$bar   ", $t);
        }
        }
        # Pac-Man (clin d’œil à ILoveCandy). Pacman n’affiche aucune barre quand sa sortie passe par
        # un filtre : l’animation est dessinée ici, sur une ligne effacée avant chaque ligne réelle
        # et redessinée juste après.
        #  - téléchargement : avancement réel, mesuré dans le cache de pacman (fichiers .part)
        #                     d’après la liste des paquets et leurs tailles ;
        #  - installation   : paquet n sur N (compteur de pacman).
        use IO::Select;
        use Time::HiRes qw(time sleep);
        our $dl_min = 4;   # secondes minimum d’animation de la barre de téléchargement
        $| = 1;
        $aw = 20;
        $ap = 0;
        $tick = 0;
        $alast = 0;
        $adrawn = 0;
        $anim = 0;
        $amode = "";
        $total_dl = 0;
        sub hr {
            my $n = shift;
            return sprintf("%d o", $n) if $n < 1024;
            my ($v, $u) = $n < 1048576 ? ($n / 1024, "Ko") : $n < 1073741824 ? ($n / 1048576, "Mo") : ($n / 1073741824, "Go");
            my $s = sprintf("%.1f", $v);
            $s =~ s/\./,/;
            return "$s $u";
        }
        sub dur {
            my $s = int(shift);
            return "$s s" if $s < 60;
            return int($s / 60) . " min " . sprintf("%02d", $s % 60) . " s";
        }
        # Octets reçus : fichiers du cache créés ou modifiés depuis le début du téléchargement
        # (pacman écrit chaque paquet dans un « .part », puis le renomme).
        sub dl_bytes {
            return 0 unless $cache ne "" && opendir(my $dh, $cache);
            my $sum = 0;
            for my $f (readdir $dh) {
                next if $f =~ /^\./;
                my $p = "$cache/$f";
                next unless -f $p;
                my @st = stat($p);
                $sum += $st[7] if $st[9] >= $dl_t0;
            }
            closedir $dh;
            return $sum;
        }
        sub start_anim {
            $amode = shift;
            $anim = 1;
            $tick = 0;
            $ap = 0;
            $adrawn = 0;
            if ($amode eq "dl") {
                $dl_t0 = int(time);   # entier : comparé aux dates de modification des fichiers
                $dl_hr0 = time;
                @samples = ();
                $last_prog = -1;
                $dl_already = 0;
                $dl_shown = 0;
                $dl_complete = 0;
                $dl_total = $total_dl // 0;
            } elsif ($amode eq "inst") {
                $inst_n = 0;
                $inst_N = 1;
                $inst_name = "";
            }
        }
        sub erase_anim {
            return unless $adrawn;
            print "\r\e[2K";
            $adrawn = 0;
        }
        sub stop_anim {
            return unless $anim;
            # Téléchargement déjà fini (cache local, réseau rapide) : la barre finit son
            # animation avant le résumé, sinon on ne voit rien.
            draw_anim(0) if $amode eq "dl" && $dl_total > 0 && !$dl_complete;   # mesure l’état réel avant l’arrêt
            while ($amode eq "dl" && $dl_complete && $dl_shown < 1) {
                draw_anim(1);
                sleep 0.12;
            }
            erase_anim();
            if ($amode eq "dl" && $dl_total > 0) {
                my $took = time - $dl_hr0;
                $took = 1 if $took < 1;
                print "${bar}\e[32m✔\e[0m \e[1;38;2;154;153;150m" . hr($dl_total) . " téléchargés en " . dur($took) . "\e[0m\n";
            }
            $anim = 0;
            $amode = "";
        }
        sub draw_anim {
            my ($advance) = @_;
            $tick++ if $advance;
            my ($pos, $text) = (0, "");
            if ($amode eq "dl" && $dl_total > 0) {
                my $now = time;
                my $cur = dl_bytes() - $dl_already;
                $cur = 0 if $cur < 0;
                $cur = $dl_total if $cur > $dl_total;
                push @samples, [$now, $cur];
                shift @samples while @samples > 1 && $now - $samples[0][0] > 3;
                my $speed = 0;
                if (@samples > 1) {
                    my $dt = $now - $samples[0][0];
                    $speed = ($cur - $samples[0][1]) / $dt if $dt > 0.4;
                }
                my $frac = $cur / $dl_total;
                if ($cur >= $dl_total * 0.995) {   # tolérance : le total est arrondi au 0,1 Ko
                    $dl_complete = 1;
                    my $e = (time - $dl_hr0) / $dl_min;
                    $frac = $e < 1 ? $e : 1;
                }
                $frac = $dl_shown if $frac < $dl_shown;   # la barre ne recule jamais
                $dl_shown = $frac;
                $pos = int($frac * ($aw - 1) + 0.5);
                $text = sprintf("%3d %%  %s / %s", int($frac * 100), hr($cur), hr($dl_total));
                if ($speed > 1024) {
                    $text .= "  " . hr($speed) . "/s";
                    $text .= "  reste " . dur(($dl_total - $cur) / $speed + 0.5) if $cur < $dl_total;
                }
                my $pk = int($frac * 1000);
                if ($pk != $last_prog) {
                    $last_prog = $pk;
                    progress(sprintf("%.4f", $frac), "Téléchargement", hr($cur) . " / " . hr($dl_total));
                }
            } elsif ($amode eq "inst") {
                my $frac = ($inst_n > 1) ? ($inst_n - 1) / $inst_N : 0;
                $pos = int($frac * ($aw - 1) + 0.5);
                $text = $inst_n ? sprintf("%d/%d  %s", $inst_n, $inst_N, $inst_name) : "Installation…";
            } else {
                $ap = ($ap + 1) % $aw if $advance;
                $pos = $ap;
                $text = "Téléchargement…";
            }
            # Largeur restante après la barre et la ligne Pac-Man : le texte ne déborde jamais.
            my $maxt = $cols - 2 * $aw - 10;
            $maxt = 12 if $maxt < 12;
            $text = substr($text, 0, $maxt - 1) . "…" if length($text) > $maxt;
            my $mouth = ($tick % 2) ? " c" : " C";
            my $left = "  " x $pos;
            my $right = " o" x ($aw - $pos - 1);
            print "\r${bar}\e[1;38;2;154;153;150m[$left\e[0m\e[1;38;2;245;194;17m$mouth\e[0m\e[1;38;2;154;153;150m$right ]\e[0m  \e[1;38;2;154;153;150m$text\e[0m\e[K";
            $adrawn = 1;
        }
        my $sel = IO::Select->new(\*STDIN);
        my $buf = "";
        my $eof = 0;
        while (!$eof) {
            my @ready = $sel->can_read($anim ? 0.06 : 1);
            if (@ready) {
                my $nread = sysread(STDIN, my $chunk, 65536);
                if (!$nread) { $eof = 1; } else { $buf .= $chunk; }
                while ($buf =~ s/^([^\n]*\n)//) {
                    erase_anim();
                    handle($1);
                }
            }
            if ($anim) {
                my $now = time;
                if ($now - $alast >= 0.12) { $alast = $now; draw_anim(1); }
                elsif (!$adrawn) { draw_anim(0); }
            } else {
                erase_anim();
            }
        }
        erase_anim();
        if (length $buf) { handle($buf); }
        stop_anim();
    '
    set -l ps $pipestatus
    __shut $BLUE
    if test $ps[1] -ne 0
        __fail 'La mise à jour des dépôts a échoué ou a été interrompue.' \
            'La mise à jour AUR n’a pas été lancée.' \
            'En cas de conflit de paquets, relance à la main : sudo pacman -Syu'
    end
    set did_std 1
end

if test $aur_count -gt 0
    # Sortie de pamac laissée telle quelle (barres de progression) : le cadre
    # n'a que ses bords haut et bas.
    __progress - 'AUR' ''
    __open $ORANGE '▼  Installation · AUR'
    pamac upgrade --aur --no-confirm
    set -l pst $status
    __shut $ORANGE
    if test $pst -ne 0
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
set -l what
test $did_std -eq 1; and set -a what (__count $std_count paquet)' des dépôts'
test $did_aur -eq 1; and set -a what (__count $aur_count paquet)' AUR'
set -l dt (math (date +%s) - $t0)
set -l dur "$dt s"
test $dt -ge 60; and set dur (math --scale=0 "$dt / 60")" min "(math $dt % 60)" s"
__note $GREEN '✔' 'Mise à jour terminée' (string join ' et ' $what)' mis à jour.' \
    "Durée : $dur · journal : "(string replace $HOME '~' $log_file)
# Fichiers .pacnew en attente (config modifiée par un paquet, à fusionner).
set -l pacnew (find /etc -name '*.pacnew' 2>/dev/null)
if test (count $pacnew) -gt 0
    set -l lines
    set -l k 0
    for f in $pacnew
        set k (math $k + 1)
        test $k -gt 6; and break
        set -a lines (__fg $DIM $f)
    end
    test (count $pacnew) -gt 6; and set -a lines (__fg $DIM '… et '(math (count $pacnew) - 6)' autres')
    set -a lines '' (__fg $DIM 'Fusionne-les avec Pacto.')
    set -l new_count (math (count $pacnew) - $pacnew_before)
    set -l title '⚠  Fichiers .pacnew à fusionner · '(count $pacnew)
    if test $new_count -gt 0
        set -l plural ''
        test $new_count -gt 1; and set plural x
        set title "$title ($new_count nouveau$plural)"
    end
    __card $ORANGE $title $lines
end
# Fiable quel que soit le nom du paquet noyau : si les modules du noyau
# en cours ont disparu, il a été remplacé.
if not test -d /usr/lib/modules/$running_kernel
    __note $RED '⚠' 'Redémarrage nécessaire' 'Le noyau a été mis à jour : redémarre pour l’utiliser.' \
        '' 'Une fois redémarré, lance : tpm-check' \
        '(le TPM peut être revenu sur le nouveau noyau ; avant le redémarrage, le test ne voit rien)'
    __notify normal 'Mise à jour terminée. Redémarre, puis lance tpm-check.'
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
# Les surcharges GResources de Nautilus (G_RESOURCE_OVERLAYS) ne servent pas ici et
# font afficher « GLib-GIO-Message » à chaque programme GIO lancé : on les retire.
unset G_RESOURCE_OVERLAYS
ptyxis --standalone --maximize -- fish "$self" "$flag"
