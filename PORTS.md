# Network Port Cheat Sheet

A quick reference of well-known ports (0–1023) plus the registered ports you will most commonly meet in labs, CTFs, and real networks.

> **Note:** This is a practical curated list, not all 65,535 port numbers (most are unassigned). Port numbers are conventions — services can run on any port.

## Contents

- [Port ranges](#port-ranges)
- [Well-Known Ports (0-1023)](#well-known-ports-0-1023)
- [Registered / Commonly Encountered Ports (1024-49151)](#registered--commonly-encountered-ports-1024-49151)
- [Dynamic / Ephemeral (49152-65535)](#dynamic--ephemeral-49152-65535)
- [Quick Category Index](#quick-category-index)
- [Reminder For Labs](#reminder-for-labs)

## Port Ranges

| Range | Meaning |
| --- | --- |
| 0–1023 | Well-known ports, assigned by IANA |
| 1024–49151 | Registered ports, vendor/application defaults |
| 49152–65535 | Dynamic/ephemeral ports, chosen by the OS for client connections |

Useful commands:

```bash
cat /etc/services             # full official list on your machine
nmap -sV -p- <ip>             # identify what is actually running, regardless of port
sudo ss -tulnp                # see what is listening locally
```

## Well-Known Ports (0-1023)

| Port | Service | Description |
| --- | --- | --- |
| `1/TCP` | `tcpmux` | TCP Port Service Multiplexer |
| `5/TCP` | `rje` | Remote Job Entry |
| `7/TCP/UDP` | `echo` | Echo service (returns whatever is sent) |
| `9/TCP/UDP` | `discard` | Discard / null sink (data is thrown away) |
| `11/TCP` | `systat` | List active users (old Unix " users " service) |
| `13/TCP/UDP` | `daytime` | Daytime protocol (RFC 867) |
| `17/TCP/UDP` | `qotd` | Quote of the Day |
| `18/TCP/UDP` | `msp` | Message Send Protocol |
| `19/TCP/UDP` | `chargen` | Character Generator (streams random characters) |
| `20/TCP` | `ftp-data` | FTP - data channel (file transfers) |
| `21/TCP` | `ftp` | FTP - control channel (commands). Often tested for anonymous login (user: anonymous). |
| `22/TCP` | `ssh` | Secure Shell - encrypted remote login, SCP/SFTP |
| `23/TCP` | `telnet` | Telnet - unencrypted remote login. Cleartext, common on old/embedded/CTF boxes. |
| `25/TCP` | `smtp` | Simple Mail Transfer Protocol (mail sending) |
| `37/TCP/UDP` | `time` | Time Protocol (RFC 868) |
| `39/TCP/UDP` | `resource` | Resource Location Protocol |
| `42/TCP/UDP` | `nameserver` | Host name server (WINS / old Internet nameserver) |
| `43/TCP` | `whois` | WHOIS - domain/IP registration lookups |
| `49/TCP/UDP` | `tacacs` | TACACS+ / TACACS - AAA authentication |
| `53/TCP/UDP` | `domain` | DNS - Domain Name System (UDP for queries, TCP for zone transfers/large replies) |
| `67/UDP` | `bootps` | DHCP server (Dynamic Host Configuration Protocol) |
| `68/UDP` | `bootpc` | DHCP client |
| `69/UDP` | `tftp` | Trivial FTP - small, no authentication, often used for PXE/network booting |
| `70/TCP` | `gopher` | Gopher - old document distribution protocol |
| `79/TCP` | `finger` | Finger - retrieve user info (old, often leaking) |
| `80/TCP` | `http` | HTTP - World Wide Web (unencrypted web) |
| `88/TCP/UDP` | `kerberos` | Kerberos - network authentication (AD domain) |
| `95/TCP` | `supdup` | SUPDUP - old terminal protocol |
| `101/TCP` | `hostname` | Hostname server (RFC 823) |
| `102/TCP` | `iso-tsap` | ISO Transport Service Access Point |
| `109/TCP` | `pop2` | Post Office Protocol v2 (obsolete) |
| `110/TCP` | `pop3` | POP3 - retrieve email from a mail server (classic enumeration target on Unix) |
| `113/TCP` | `auth` | Ident / auth - old user identification service |
| `115/TCP` | `sftp` | Simple File Transfer Protocol (NOT SSH SFTP) |
| `117/TCP` | `uucp-path` | UUCP path service |
| `119/TCP` | `nntp` | Network News Transfer Protocol (Usenet) |
| `123/UDP` | `ntp` | Network Time Protocol (clock sync; can be abused for amplification DDoS) |
| `137/UDP` | `netbios-ns` | NetBIOS Name Service (Windows name resolution) |
| `138/UDP` | `netbios-dgm` | NetBIOS Datagram Service |
| `139/TCP` | `netbios-ssn` | NetBIOS Session Service (SMB over NetBIOS) |
| `143/TCP` | `imap` | IMAP - retrieve/sync email (mailbox stays server-side) |
| `161/UDP` | `snmp` | Simple Network Management Protocol - device info (community strings like " public " are often weak) |
| `162/UDP` | `snmptrap` | SNMP trap receiver (alerts from devices) |
| `179/TCP` | `bgp` | Border Gateway Protocol (routing between networks) directory services (Active Directory) |
| `427/UDP` | `svrloc` | Service Location Protocol (SLP) |
| `443/TCP` | `https` | HTTP over TLS/SSL - encrypted web |
| `444/TCP` | `snpp` | Simple Network Paging Protocol |
| `465/TCP` | `smtps` | SMTP over SSL/TLS (legacy " implicit TLS " mail) |
| `500/UDP` | `isakmp` | IKE - Internet Key Exchange, IPsec VPN negotiation |
| `512/TCP` | `exec` | Remote exec (r-exec, part of the old r* services) |
| `513/TCP` | `login` | rlogin - remote login (trust-based, insecure) |
| `514/TCP` | `shell` | rsh - remote shell (trust-based, insecure) |
| `514/UDP` | `syslog` | Syslog - system logging |
| `515/TCP` | `lpd` | Line Printer Daemon (Unix printing) |
| `517/UDP` | `talk` | Talk - old chat service |
| `518/UDP` | `ntalk` | New Talk - old chat service |
| `520/UDP` | `eigrp` | Enhanced Interior Gateway Routing Protocol (Cisco) |
| `521/UDP` | `ripng` | Routing Information Protocol next generation |
| `525/TCP` | `timed` | Time daemon (old Unix) |
| `548/TCP` | `afp` | Apple Filing Protocol (Mac file sharing) |
| `554/TCP` | `rtsp` | Real Time Streaming Protocol (media streaming) |
| `587/TCP` | `submission` | SMTP message submission (STARTTLS, modern mail) |
| `593/TCP` | `http-rpc-epmap` | HTTP RPC endpoint mapper |
| `623/UDP` | `rmcp` | IPMI / BMC remote management (often weak passwords) |
| `636/TCP` | `ldaps` | LDAP over TLS/SSL |
| `873/TCP` | `rsync` | rsync - file synchronisation (can allow anonymous module listing / file reads if misconfigured) |
| `989/TCP` | `ftps-data` | FTPS - data channel (implicit TLS) |
| `990/TCP` | `ftps-control` | FTPS - control channel (implicit TLS) |
| `993/TCP` | `imaps` | IMAP over SSL/TLS |
| `995/TCP` | `pop3s` | POP3 over SSL/TLS |

- 111/TCP/UDP rpcbind            sunrpc / portmapper - maps RPC services to ports
- 389/TCP/UDP ldap               Lightweight Directory Access Protocol - queries
- 631/TCP/UDP ipp                Internet Printing Protocol (CUPS)

## Registered / Commonly Encountered Ports (1024-49151)

| Port | Service | Description |
| --- | --- | --- |
| `1080/TCP` | `socks` | SOCKS proxy (often used with Nmap --proxies) |
| `1099/TCP` | `rmi` | Java RMI registry / JRMP (deserialisation attacks) |
| `1352/TCP` | `lotus-notes` | IBM Lotus Notes / Domino |
| `1433/TCP` | `ms-sql-s` | Microsoft SQL Server (default instance) |
| `1434/UDP` | `ms-sql-browser` | SQL Server Browser - lists instances/ports |
| `1521/TCP` | `oracle` | Oracle Database TNS listener |
| `1526/TCP` | `oracle?` | Oracle alternative listener port |
| `1720/TCP` | `h323` | H.323 video conferencing |
| `1723/TCP` | `pptp` | Point-to-Point Tunneling Protocol (VPN) |
| `1883/TCP` | `mqtt` | MQTT message broker (IoT) |
| `1900/UDP` | `ssdp` | SSDP / UPnP discovery (amplification target) |
| `2082/TCP` | `cpanel` | cPanel hosting control panel |
| `2083/TCP` | `cpanel-ssl` | cPanel over HTTPS |
| `2086/TCP` | `whm` | WebHost Manager |
| `2087/TCP` | `whm-ssl` | WebHost Manager over HTTPS |
| `2095/TCP` | `webmail` | Webmail (HTTP) |
| `2096/TCP` | `webmail-ssl` | Webmail over HTTPS |
| `2181/TCP` | `zookeeper` | Apache ZooKeeper |
| `2375/TCP` | `docker` | Docker daemon API - UNENCRYPTED, often critical if exposed (container takeover) |
| `2376/TCP` | `docker-tls` | Docker daemon API with TLS |
| `3128/TCP` | `squid` | Squid / generic HTTP forward proxy |
| `3268/TCP` | `msft-gc` | Active Directory Global Catalog (LDAP) |
| `3269/TCP` | `msft-gc-ssl` | Global Catalog over TLS |
| `3306/TCP` | `mysql` | MySQL / MariaDB database |
| `3389/TCP` | `ms-wbt-server` | Microsoft Remote Desktop Protocol (RDP) |
| `3690/TCP` | `svn` | Subversion version control |
| `4369/TCP` | `epmd` | Erlang Port Mapper Daemon |
| `4444/TCP` | `metasploit?` | De facto standard Metasploit handler / reverse shell port (not officially assigned) |
| `4500/UDP` | `ipsec-nat-t` | IPsec NAT-Traversal (with IKE on 500) |
| `5000/TCP` | `(varies)` | Often UPnP, Python/Flask dev server, or custom app |
| `5061/TCP` | `sips` | SIP over TLS |
| `5432/TCP` | `postgresql` | PostgreSQL database |
| `5601/TCP` | `kibana` | Elastic Kibana dashboard |
| `5631/TCP` | `pcanywhere` | Symantec pcAnyWhere (old remote access) |
| `5632/UDP` | `pcanywhere-data` | pcAnyWhere data channel |
| `5900/TCP` | `vnc` | VNC remote desktop (5900 = display :0) |
| `5901/TCP` | `vnc-1` | VNC display :1 (5900 + display number) |
| `5985/TCP` | `winrm` | Windows Remote Management over HTTP |
| `5986/TCP` | `winrm-ssl` | Windows Remote Management over HTTPS |
| `6000/TCP` | `x11` | X Window System display :0 |
| `6001/TCP` | `x11-1` | X11 display :1 |
| `6379/TCP` | `redis` | Redis in-memory data store (often exposed) |
| `6443/TCP` | `kubernetes` | Kubernetes API server |
| `7001/TCP` | `weblogic` | Oracle WebLogic admin console |
| `7002/TCP` | `weblogic-ssl` | WebLogic over SSL |
| `7070/TCP` | `http-alt?` | Common alt HTTP / RealServer |
| `8000/TCP` | `http-alt` | Alternative HTTP / Django / Python dev server |
| `8008/TCP` | `http-alt` | Alternative HTTP (often avoids filtering) |
| `8009/TCP` | `ajp13` | Apache JServ Protocol (Tomcat connector; Ghostcat vulnerability CVE-2020-1938) |
| `8080/TCP` | `http-proxy` | Alternative HTTP / Apache Tomcat / proxies |
| `8081/TCP` | `tproxy` | Alternative HTTP / admin panels |
| `8090/TCP` | `http-alt` | Alternative HTTP / Jenkins sometimes |
| `8098/TCP` | `http-alt` | Alternative HTTP |
| `8100/TCP` | `http-alt` | Alternative HTTP |
| `8443/TCP` | `https-alt` | Alternative HTTPS / admin panels / Tomcat SSL |
| `8500/TCP` | `consul` | HashiCorp Consul service discovery |
| `8888/TCP` | `http-alt` | Alternative HTTP / Jupyter Notebook default |
| `9000/TCP` | `app-server` | MinIO / PHP-FPM / various app defaults |
| `9001/TCP` | `tor-orport?` | Tor OR port / app admin ports |
| `9042/TCP` | `cassandra` | Apache Cassandra database |
| `9090/TCP` | `admin?` | Prometheus / Oracle Enterprise Manager / various |
| `9100/TCP` | `jetdirect` | Raw printing (HP JetDirect); also Prometheus node exporter sometimes |
| `9200/TCP` | `elasticsearch` | Elasticsearch HTTP API (data leaks if exposed) |
| `9300/TCP` | `elasticsearch-cluster` | Elasticsearch node-to-node transport |
| `9418/TCP` | `git` | Git daemon (git:// protocol) |
| `10000/TCP` | `webmin` | Webmin admin panel / VNC alt (10000+display) |
| `10250/TCP` | `kubelet` | Kubernetes kubelet API (sensitive if exposed) |
| `10255/TCP` | `kubelet-readonly` | Kubernetes read-only port (deprecated) |
| `15672/TCP` | `rabbitmq-mgmt` | RabbitMQ management UI |
| `16379/TCP` | `redis-cluster` | Redis cluster bus |
| `27017/TCP` | `mongodb` | MongoDB database (no auth by default in old versions) |
| `27018/TCP` | `mongodb-shard` | MongoDB shard server |
| `50000/TCP` | `app?` | Often SAP / IBM / custom apps |

- 1194/TCP/UDP openvpn           OpenVPN default port (often changed by config)
- 2049/TCP/UDP nfs                Network File System (Unix file sharing)
- 5060/TCP/UDP sip                Session Initiation Protocol (VoIP)
- 6660-6669/TCP irc              Internet Relay Chat (6667 most common)
- 11211/TCP/UDP memcached        Memcached cache (often unauthenticated)

## Dynamic / Ephemeral (49152-65535)

- Client-side source ports chosen by the OS. Some tools default into this range:
- 49152+/TCP   RPC services sometimes land here (rpcbind tells you which)
- 55555/TCP    common Metasploit/reverse-shell callback port (unofficial)

## Quick Category Index

- Web:             80, 443, 8000, 8008, 8080, 8081, 8443, 8888, 9000
- File transfer:   20, 21, 69, 873, 2049, 548
- Mail:            25, 110, 143, 465, 587, 993, 995
- Remote access:   22, 23, 3389, 5900-5903, 5985, 5986, 6000-6003
- Directory/AAA:   49, 88, 389, 636, 3268, 3269
- Databases:       1433, 1434, 1521, 3306, 5432, 6379, 9042, 9200, 11211, 27017
- Network infra:   53, 67, 68, 111, 123, 161, 162, 179, 500, 4500
- Windows/NetBIOS: 137, 138, 139, 445
- VPN/Proxy:       500, 1194, 1723, 3128, 1080, 4500
- Printing:        515, 631, 9100
- Dev/Cloud:       2375, 2376, 6443, 10250, 10255

## Reminder For Labs

- A port number is only a convention - services can run on any port.
- Always confirm with:  nmap -sV -p- <target-ip>
Common CTF starting points:

```bash
nmap -sV -sC <ip>
telnet <ip> 23
curl -i http://<ip>:<port>
```
