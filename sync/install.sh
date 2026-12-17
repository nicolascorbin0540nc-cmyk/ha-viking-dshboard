#!/bin/sh
# ── ᛗ Domus Viking : synchronisation vers Home Assistant ──
# À exécuter dans le terminal de Home Assistant
# (addon "Advanced SSH & Web Terminal" ou terminal de Studio Code Server ;
#  git doit être disponible).
#
#   sh /config/.domus-viking/sync/install.sh
#
set -e

REPO="https://github.com/nicolascorbin0540nc-cmyk/ha-viking-dshboard.git"
DIR="/config/.domus-viking"

# 1. Récupérer la dernière version du dépôt
if [ -d "$DIR/.git" ]; then
  echo "→ Mise à jour du dépôt…"
  git -C "$DIR" pull --ff-only
else
  echo "→ Clonage du dépôt…"
  git clone --depth 1 "$REPO" "$DIR"
fi

# 2. Copier les fichiers dans la configuration HA
mkdir -p /config/themes /config/automations /config/www/viking
cp -f "$DIR/themes/viking.yaml"        /config/themes/viking.yaml
cp -f "$DIR/lovelace/ui-lovelace.yaml" /config/ui-lovelace.yaml
cp -f "$DIR/automations/gardien.yaml"  /config/automations/gardien.yaml

# 3. Vérifier la vidéo du gardien
if [ ! -f /config/www/viking/gardien.mp4 ]; then
  echo ""
  echo "⚠  Place ta vidéo dans /config/www/viking/gardien.mp4"
  echo "   (via Samba, Studio Code Server ou File editor)"
  echo ""
fi

# 4. Rappels de configuration
echo "✅ Fichiers synchronisés :"
echo "   - /config/themes/viking.yaml"
echo "   - /config/ui-lovelace.yaml"
echo "   - /config/automations/gardien.yaml"
echo ""
echo "Vérifie que configuration.yaml contient :"
echo "  homeassistant:"
echo "    themes: !include_dirmerge_named themes"
echo "  lovelace:"
echo "    mode: yaml"
echo "    filename: ui-lovelace.yaml"
echo "  automation: !include_dirmerge_named automations"
echo ""
echo "Puis : crée le helper input_boolean.gardien (Bouton),"
echo "charge le thème 'viking' dans ton profil et redémarre HA."
