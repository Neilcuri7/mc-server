#!/usr/bin/env bash
set -euo pipefail

SENTINEL="/var/lib/minecraft-world-imported"
SERVER_DIR="/srv/minecraft/survival"
WORLD_DIR="$SERVER_DIR/world"
SERVICE="minecraft-server-survival.service"

usage() {
  echo "Uso: sudo mc-import-world [--force] <ruta-al-mundo.zip|.tar.gz|.tar.zst|carpeta>"
  exit 1
}

FORCE=0
if [[ "${1:-}" == "--force" ]]; then
  FORCE=1
  shift
fi

INPUT="${1:-}"
if [[ -z "$INPUT" || ! -e "$INPUT" ]]; then
  usage
fi

if [[ "$EUID" -ne 0 ]]; then
  echo "Error: ejecuta este comando con sudo."
  exit 1
fi

if [[ -f "$SENTINEL" && "$FORCE" -ne 1 ]]; then
  echo "El mundo ya fue importado anteriormente ($(cat "$SENTINEL"))."
  echo "Por seguridad no se sobrescribirá. Si realmente quieres reemplazarlo, usa --force."
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

echo "[1/5] Preparando archivos del mundo desde: $INPUT"
if [[ -d "$INPUT" ]]; then
  cp -a "$INPUT" "$TMP_DIR/extracted"
elif [[ "$INPUT" == *.zip ]]; then
  unzip -q "$INPUT" -d "$TMP_DIR/extracted"
elif [[ "$INPUT" == *.tar.gz || "$INPUT" == *.tgz ]]; then
  mkdir -p "$TMP_DIR/extracted"
  tar -xzf "$INPUT" -C "$TMP_DIR/extracted"
elif [[ "$INPUT" == *.tar.zst ]]; then
  mkdir -p "$TMP_DIR/extracted"
  tar --zstd -xf "$INPUT" -C "$TMP_DIR/extracted"
else
  echo "Error: formato no soportado. Usa una carpeta, .zip, .tar.gz o .tar.zst."
  exit 1
fi

# Locate level.dat inside the extracted tree (handles archives with or without a top-level folder)
LEVEL_DAT="$(find "$TMP_DIR/extracted" -maxdepth 3 -name 'level.dat' | head -n 1 || true)"
if [[ -z "$LEVEL_DAT" ]]; then
  echo "Error: no se encontró 'level.dat' dentro de $INPUT. ¿Seguro que es un mundo de Minecraft?"
  exit 1
fi
SOURCE_WORLD_DIR="$(dirname "$LEVEL_DAT")"

echo "[2/5] Deteniendo $SERVICE..."
systemctl stop "$SERVICE" || true

if [[ -d "$WORLD_DIR" ]]; then
  BACKUP_OLD="$SERVER_DIR/world.pre-import.$(date +%Y%m%d-%H%M%S)"
  echo "[3/5] Respaldando mundo previo en $BACKUP_OLD..."
  mv "$WORLD_DIR" "$BACKUP_OLD"
else
  echo "[3/5] No había mundo previo; creando destino..."
  mkdir -p "$SERVER_DIR"
fi

echo "[4/5] Copiando mundo importado y ajustando permisos..."
cp -a "$SOURCE_WORLD_DIR" "$WORLD_DIR"
chown -R minecraft:minecraft "$WORLD_DIR"

date -Iseconds > "$SENTINEL"

echo "[5/5] Iniciando $SERVICE..."
systemctl start "$SERVICE"

echo "¡Listo! Mundo importado una única vez y servidor iniciado."
echo "Puedes ver los logs con: journalctl -u $SERVICE -f"
