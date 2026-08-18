# corescript 2.0

Recon-Launcher für Kali Rolling. Nachfolger von corescript 1.0.2 (2020/2021).

```
corescript              # Menü
corescript status
corescript recon ziel.tld
corescript sniper ziel.tld
corescript sherlock username
corescript wifi airgeddon
```

## Was neu ist

v1 hat Frameworks geklont, Payload-Kits installiert und `04-h4cK3D` angefasst.  
v2 startet nur noch **Kali-Pakete** und das bereits installierte **Sn1per 9.2**.

| v1 | v2 |
|---|---|
| Arachni 1.5, HiddenEye, TheFatRat, Veil, Zirikatu | — entfernt |
| 03-botnet, Xerxes, Ufonet | — entfernt |
| Sync / Grub aus `04-h4cK3D` | **gesperrt, wird nie gelesen** |
| lscript 2.1.5 | airgeddon / wifite / bettercap |
| Nuclei über 2021er-Binary | Kali Nuclei 3.x |

Scan-Output landet in `~/c0r3/02-workspace/loot/`.

## Installation

Das Repo liegt unter `/root` (nur die Projekt-Dateien sind getrackt). Systemweit:

```
ln -sfn /usr/share/corescript/corescript /usr/bin/corescript
```

`install.sh` aus v1 gibt es nicht mehr — keine interaktiven Git-Klone.

## Module

- **recon** — nmap, nuclei, subfinder, httpx-toolkit, gau
- **sniper** — `/usr/bin/sniper` (Community Edition 9.2)
- **web** — whatweb, gobuster, ffuf, wpscan, searchsploit
- **osint** — sherlock, theHarvester, recon-ng
- **wifi** — airgeddon, wifite, bettercap
- **system** — apt full-upgrade + nuclei templates

## Lizenz

GPL-3.0. (c) d43M0n23 / 3xpl0it.com
