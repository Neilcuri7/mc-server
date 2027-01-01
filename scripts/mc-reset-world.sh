#!/usr/bin/env bash
set -euo pipefail

SERVER_DIR="/srv/minecraft/survival"
WORLD_DIR="$SERVER_DIR/world"
SENTINEL="/var/lib/minecraft-world-imported"
SERVICE="minecraft-server-survival.service"

if [[ "$EUID" -ne 0 ]]; then
  echo "Error: ejecuta este comando con sudo."
  exit 1
fi

echo "[1/3] Deteniendo $SERVICE..."
systemctl stop "$SERVICE" || true

if [[ -d "$WORLD_DIR" ]]; then
  BACKUP_OLD="$SERVER_DIR/world.archived.$(date +%Y%m%d-%H%M%S)"
  echo "[2/3] Archivando mundo anterior en $BACKUP_OLD..."
  mv "$WORLD_DIR" "$BACKUP_OLD"
else
  echo "[2/3] No había mundo previo."
fi

rm -f "$SENTINEL"

echo "[3/3] Iniciando $SERVICE para generar un mundo nuevo desde cero..."
systemctl start "$SERVICE"

echo "¡Listo! El servidor está generando un mundo nuevo."
echo "Puedes ver el progreso con: journalctl -u $SERVICE -f"
