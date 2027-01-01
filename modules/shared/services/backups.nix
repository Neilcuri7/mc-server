{ config, lib, pkgs, ... }:

let
  cfg = config.mcBackup;

  backupScript = pkgs.writeShellApplication {
    name = "mc-daily-backup";
    runtimeInputs = with pkgs; [ coreutils findutils gnutar zstd mcrcon rsync openssh ];
    text = ''
      set -euo pipefail

      WORLD_DIR="/srv/minecraft/survival/world"
      BACKUP_DIR="/var/backups/minecraft"
      RCON_HOST="127.0.0.1"
      RCON_PORT="25575"
      RCON_PASS_FILE="${cfg.rconPasswordFile}"
      RETENTION_DAYS="${toString cfg.retentionDays}"
      TIMESTAMP="$(date +%Y-%m-%d_%H-%M)"
      ARCHIVE="$BACKUP_DIR/world-$TIMESTAMP.tar.zst"

      if [ ! -d "$WORLD_DIR" ]; then
        echo "[mc-backup] World directory $WORLD_DIR does not exist yet. Skipping."
        exit 0
      fi

      mkdir -p "$BACKUP_DIR"

      RCON_PASS=""
      if [ -r "$RCON_PASS_FILE" ]; then
        RCON_PASS="$(tr -d '\n' < "$RCON_PASS_FILE")"
      fi

      rcon() {
        if [ -n "$RCON_PASS" ]; then
          mcrcon -H "$RCON_HOST" -P "$RCON_PORT" -p "$RCON_PASS" "$1" || true
        fi
      }

      cleanup() {
        rm -f "$ARCHIVE.tmp"
        rcon "save-on"
        rcon "say [Backup] Completado."
      }
      trap cleanup EXIT

      echo "[mc-backup] Pausing world saves via RCON..."
      rcon "say [Backup] Iniciando respaldo diario..."
      rcon "save-off"
      rcon "save-all flush"
      sleep 3

      echo "[mc-backup] Archiving $WORLD_DIR -> $ARCHIVE"
      tar --zstd --exclude='world/session.lock' -cf "$ARCHIVE.tmp" -C /srv/minecraft/survival world
      mv "$ARCHIVE.tmp" "$ARCHIVE"

      echo "[mc-backup] Pruning local backups older than $RETENTION_DAYS days..."
      find "$BACKUP_DIR" -type f -name 'world-*.tar.zst' -mtime +"$RETENTION_DAYS" -delete

      ${lib.optionalString (cfg.remoteTarget != "") ''
        echo "[mc-backup] Syncing last $RETENTION_DAYS days to ${cfg.remoteTarget}..."
        rsync -av --delete \
          -e "ssh -i ${cfg.sshKeyPath} -o BatchMode=yes -o StrictHostKeyChecking=accept-new" \
          "$BACKUP_DIR/" "${cfg.remoteTarget}/"
      ''}

      echo "[mc-backup] Done."
    '';
  };
in
{
  options.mcBackup = {
    enable = lib.mkEnableOption "Daily Minecraft world backups with 5-day retention";

    retentionDays = lib.mkOption {
      type = lib.types.int;
      default = 5;
      description = "Number of days to keep backups locally and on the remote PC.";
    };

    schedule = lib.mkOption {
      type = lib.types.str;
      default = "04:00";
      description = "systemd OnCalendar schedule for daily backups.";
    };

    rconPasswordFile = lib.mkOption {
      type = lib.types.str;
      default = "/run/secrets/mc-rcon-password";
      description = "Path to a root-readable file containing the local RCON password (managed via sops-nix).";
    };

    remoteTarget = lib.mkOption {
      type = lib.types.str;
      default = "";
      example = "rylai@haimiya:/mnt/storage/backups/minecraft";
      description = "Optional rsync destination over Tailscale SSH. Uses --delete to mirror the 5-day retention.";
    };

    sshKeyPath = lib.mkOption {
      type = lib.types.str;
      default = "/root/.ssh/mc-backup-ed25519";
      description = "SSH private key path used to sync backups to remoteTarget.";
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.services.mc-daily-backup = {
      description = "Daily Minecraft world backup (RCON + zstd + rsync)";
      after = [ "network-online.target" "tailscaled.service" ];
      wants = [ "network-online.target" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${backupScript}/bin/mc-daily-backup";
        Nice = 19;
        IOSchedulingClass = "idle";
      };
    };

    systemd.timers.mc-daily-backup = {
      description = "Run Minecraft daily backup";
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnCalendar = "*-*-* ${cfg.schedule}:00";
        Persistent = true;
      };
    };
  };
}
