# Network Port Cheat Sheet

A compact, searchable reference of TCP/UDP ports and what they do — built for students, CTF players, and anyone doing network enumeration.

Two formats are included:

- **[PORTS.md](PORTS.md)** — nicely formatted Markdown for reading on GitHub
- **[PORTS.txt](PORTS.txt)** — plain text, designed for `cat` / `grep` from the terminal

## Features

- All well-known ports **0–1023**, with protocol and a short description
- Commonly encountered registered ports (databases, admin panels, VPNs, proxies, cloud tooling)
- Practical security notes on frequently misconfigured services
- Quick category index (web, mail, databases, remote access, etc.)
- A tiny `ports` command so the data is reachable from any directory

## Install

```bash
git clone https://github.com/<your-username>/network-ports-cheatsheet.git
cd network-ports-cheatsheet
./install.sh
```

This copies:

- `bin/ports` → `~/.local/bin/ports`
- `PORTS.txt` → `~/.local/share/network-ports-cheatsheet/PORTS.txt`

If `~/.local/bin` is not on your PATH, add this to `~/.profile` (or `~/.bashrc`) and open a new terminal:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Manual install also works — just put `PORTS.txt` anywhere and set:

```bash
export PORTS_CHEATSHEET_FILE=/path/to/PORTS.txt
```

## Usage

```bash
ports                       # print the whole cheat sheet
ports | grep -i ftp         # pipe it like any other text
ports 23                    # search for a term (case-insensitive)
ports redis                 # search by service name
ports '3306|5432|27017'     # extended regex search
ports '^23/'                # exact port match
ports -h                    # help
```

You can also skip the command entirely:

```bash
grep -i 'smb' PORTS.txt
cat PORTS.txt | grep -i 'http'
```

## Contents

See [PORTS.md](PORTS.md) for the full list. Highlights:

| Category | Ports |
| --- | --- |
| Web | 80, 443, 8000, 8080, 8443, 8888 |
| File transfer | 20, 21, 69, 873, 2049 |
| Mail | 25, 110, 143, 465, 587, 993, 995 |
| Remote access | 22, 23, 3389, 5900+, 5985, 5986 |
| Databases | 1433, 1521, 3306, 5432, 6379, 9200, 27017 |
| Windows / NetBIOS | 137, 138, 139, 445 |
| VPN / Proxy | 500, 1080, 1194, 1723, 3128, 4500 |

## Notes on accuracy

Port numbers are conventions, not guarantees. A service can run on any port, so always verify with a version scan:

```bash
nmap -sV -p- <target-ip>
```

Sources used: [IANA service name and port number registry](https://www.iana.org/assignments/service-names-port-numbers/service-names-port-numbers.xhtml), `/etc/services`, Nmap's service database, and common lab/CTF experience.

## Contributing

Pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for the short version. Keep entries concise, factual, and consistent with the existing format.

## License

Released under the MIT License — see [LICENSE](LICENSE).
