# Migration von corescript 1.0.2 und lscript 2.1.5

## corescript 1.0.2

Altes Binary: `/usr/share/corescript-1.0.2.bak/`  
Neues Binary: `/usr/share/corescript/` → `/usr/bin/corescript`

v1 war ein Installer (git clone + pip). v2 ist ein Launcher.

Nicht übernommen:

- HiddenEye, TheFatRat, Debinject, Veil, Zirikatu, RivIP
- 03-botnet (Ufonet, Xerxes, ddostor)
- alles unter `c0r3/04-h4cK3D` (private Sync-Quelle, unangetastet)
- Fluxion, wifiphisher, WiFi-Pumpkin, Ghost-Phisher

Die Verzeichnisse in `~/c0r3/01-frames/` bleiben als Archiv liegen.

## lscript 2.1.5

Archiv:

- `~/lscript/` (Original-Tree)
- `~/.local/backup-lscript-2021/` (ehemals `/bin/lscript`)

`l` im PATH war ohnehin vom Zsh-Alias `ls -CF` überdeckt.  
WiFi läuft über `corescript wifi`.

## recon.sh / d43M0n23_update

Beide rufen jetzt `corescript` auf. Originale liegen nebenan mit Suffix `.2021`.
