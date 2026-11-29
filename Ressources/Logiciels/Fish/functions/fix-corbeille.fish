function fix-corbeille --description "Réparer la corbeille Nautilus (redémarre gvfs)"
    # Corbeille inaccessible ("les emplacements trash ne sont pas pris en charge")
    # et icônes de dossiers manquantes dans Nautilus après une mise à jour :
    # redémarre le daemon gvfs de la session et relance Nautilus proprement.

    echo "→ Redémarrage des services gvfs..."
    for svc in gvfs-daemon gvfs-metadata gvfs-udisks2-volume-monitor
        if systemctl --user list-unit-files "$svc.service" --no-legend 2>/dev/null | grep -q .
            systemctl --user restart "$svc" 2>/dev/null
            echo "   ✓ $svc"
        end
    end

    echo "→ Fermeture de Nautilus (connexion D-Bus périmée)..."
    if pgrep -x nautilus >/dev/null
        pkill -x nautilus 2>/dev/null
        echo "   ✓ fermé — il faudra le rouvrir"
    else
        echo "   ✓ aucun Nautilus actif"
    end

    sleep 2

    echo "→ Vérification du backend..."
    if command -q gio
        set -l count (gio trash --list 2>/dev/null | wc -l)
        if test $status -eq 0
            echo "   ✓ corbeille accessible ($count élément(s))"
        else
            echo "   ✗ la corbeille ne répond toujours pas"
        end
    end

    echo "✔ Terminé : rouvre Nautilus, la corbeille doit fonctionner."
end
