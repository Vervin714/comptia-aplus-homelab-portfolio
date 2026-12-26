# 🌐 CompTIA A+ Core 1 (`220-1201`) — Domain 2: Networking Complete Study Guide (Objectives 2.1 – 2.8)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-1\Core1_Domain2_Networking.md`
>
> **Exam Weight:** **23% of the Core 1 (`220-1201`) Examination**
>
> **Coverage:** All `TCP`/`UDP` Ports, `PDU` Hierarchy, Switching/`VLAN`/`PoE`/`SDN`, Wi-Fi Standards & Antennas, `DNS`/`DoT`/`DoH`, `DHCP` `DORA` & Timers, `IPv4`/`IPv6`/`NAT`/`VPN`, `SAN` vs. `NAS`, ISP Tiers & Field Tools

### 4-Color Study Key
* 🔴 **Red** — Safety Warnings & Exam Traps (cleartext protocols, `APIPA`, `2.4 GHz` overlap, `MAC` vs. `IPv6`, rogue `WAP` plug-in)
* 🟡 **Yellow** — Must-Memorize Numbers, Specifications, Ports & Acronyms (every CompTIA port, `PoE` watts, Wi-Fi speeds, `DHCP` `T1`/`T2`)
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes (`VLAN` mismatch, blocked `TCP 53`, bad `SSL` certs, "Forget the Network")
* 🟢 **Green** — Pro Tips & Best Practices (`SOHO` offline setup, single-digit static IPs, "Open Window" port model)

---

## Objective 2.1 — Common Ports, Protocols (`TCP`/`UDP`/`ICMP`) & `PDU` Hierarchy

* 🟡 **Protocol Data Unit (`PDU`) Encapsulation Hierarchy:** Layer 7–5 **Data** → Layer 4 **Segment** (`TCP`) / **Datagram** (`UDP`) → Layer 3 **Packet** (`IP`) → Layer 2 **Frame** (`MAC`/Ethernet) → Layer 1 **Bits** (electrical/light/RF).
* 🟡 **Port Number Ranges (16-bit, `0–65535`):** **Well-Known (`0–1023`)**, **Registered (`1024–49151` — e.g., `RDP 3389`)**, **Dynamic / Ephemeral (`49152–65535` — temporary client ports)**. 🟢 **Memory Hook:** An `IP` address is the street address; a **Port Number** is the **"Open Window"** delivering data to the exact app inside!
* 🟡 **`TCP` vs. `UDP` vs. `ICMP`:** **`TCP`** = connection-oriented 3-way handshake (`SYN`, `SYN-ACK`, `ACK`) + guaranteed delivery; **`UDP`** = connectionless, low-latency fire-and-forget; **`ICMP`** = Layer 3 diagnostics (`ping`, `tracert` — zero ports! 🔴 If `HTTPS 443` loads while `ping` fails, a firewall is simply blocking `ICMP`!).

| Port(s) | Proto | Full Name & High-Yield Exam Role |
| :--- | :--- | :--- |
| **`20` / `21`** | `TCP` | **File Transfer Protocol (`FTP`):** `21` Control, `20` Data (🔴 unencrypted! Use **`SFTP` `22`** or **`FTPS` `989/990`**). **Active Mode** = server initiates inbound data (often blocked by `NAT`); **Passive Mode (`PASV`)** = client initiates both connections cleanly behind `NAT`. |
| **`22`** | `TCP` | **Secure Shell (`SSH`) / `SFTP` / `SCP`:** Encrypted remote CLI & secure file transfer (replaces Telnet). |
| **`23`** | `TCP` | **Telnet:** 🔴 Unencrypted cleartext remote CLI—never deploy on untrusted networks! |
| **`25` / `465` / `587`** | `TCP` | **Simple Mail Transfer Protocol (`SMTP`):** `25` unencrypted routing; `465` implicit `TLS`; `587` `STARTTLS` client submission. |
| **`53` / `853`** | `TCP`/`UDP` | **Domain Name System (`DNS`):** `UDP 53` standard queries; **`TCP 53` zone transfers**; **`DoT` (`DNS` over `TLS`) = `TCP 853`**; **`DoH` (`DNS` over `HTTPS`) = `TCP 443`**. |
| **`67` / `68`** | `UDP` | **Dynamic Host Configuration Protocol (`DHCP`):** `67` Server, `68` Client (`DORA`). |
| **`80` / `443`** | `TCP` | **`HTTP` (`80` cleartext) / `HTTPS` (`443` `TLS` encrypted)**. |
| **`110` / `995`** | `TCP` | **`POP3` (`110`) / `POP3S` (`995` `TLS`):** Downloads email locally to one device. |
| **`123`** | `UDP` | **Network Time Protocol (`NTP`):** Clock synchronization (vital for Kerberos & logs). |
| **`137`–`139`** | `TCP`/`UDP` | **`NetBIOS` over `TCP/IP` (`NetBT`):** Legacy 15-char Windows LAN naming/sessions. |
| **`143` / `993`** | `TCP` | **`IMAP` (`143`) / `IMAPS` (`993` `TLS`):** Syncs mail folders across all devices *(hook: both end in `3`!)*. |
| **`161` / `162`** | `UDP` | **Simple Network Management Protocol (`SNMP`):** `161` polling, `162` alert traps (use **`SNMPv3`** for encryption). |
| **`389` / `636`** | `TCP` | **`LDAP` (`389`) / `LDAPS` (`636`):** Active Directory directory queries. |
| **`445`** | `TCP` | **Server Message Block (`SMB`) / `CIFS`:** Modern Windows/macOS/Samba file & print sharing *(legacy Apple = `AFP`; native Linux/Unix = **`NFS` `TCP/UDP 2049`**)*. |
| **`515` / `631` / `9100`** | `TCP` | **Network Printing:** **`LPD/LPR` (`515`)**, **Internet Printing Protocol (`IPP` — `631`)**, **`RAW` / JetDirect (`9100`)**. |
| **`3260`** | `TCP` | **Internet `SCSI` (`iSCSI`):** Block-level `SAN` storage over standard Ethernet (`Initiator` → `Target`). |
| **`3389` / `5900`** | `TCP` | **Remote Desktop Protocol (`RDP` — `3389`)** vs. **Virtual Network Computing (`VNC` — `5900`)**. |

---

## Objective 2.2 — Networking Hardware, `VLANs`, `PoE`, Firewalls & `SDN`

* 🟡 **Core Layer 1–3 Infrastructure:**
  * **Hub (Layer 1 — Legacy):** Repeats traffic out every port; 1 shared collision domain, half-duplex.
  * **Switch (Layer 2 — Managed vs. Unmanaged):** Forwards frames by 48-bit `MAC` address; **every port is its own collision domain** (all ports share 1 broadcast domain unless split with **Virtual Local Area Networks (`VLANs`)** on a Managed Switch!).
    * **Access Port:** Assigned to 1 `VLAN` for endpoints; **Trunk Port (`IEEE 802.1Q`)** carries tagged traffic for multiple `VLANs` between switches/routers. 🔵 **Classic Clue:** Two PCs on the same switch/subnet with green link lights that cannot ping each other → **assigned to different `VLANs`!**
    * **Port Security:** Restricts allowed `MAC` addresses per switch port (sticky `MAC` / max 1 `MAC` — shuts down port if unauthorized device plugs in).
  * **Router (Layer 3):** Connects separate `IP` networks via Routing Tables (`0.0.0.0/0` Default Route) and **breaks up broadcast domains**.
  * **Power over Ethernet (`PoE`):** Delivers `DC` power + data over Cat 5e/6 to `WAPs`, `VoIP` phones, and cameras: **`802.3af` (`PoE` = `15.4 W` port / `12.95 W` device)**, **`802.3at` (`PoE+` = `30 W` / `25.5 W`)**, **`802.3bt` (`PoE++` = `60 W` Type 3 / `100 W` Type 4)**. Use an inline **PoE Injector (midspan)** with non-`PoE` switches.
  * **Firewalls & `DMZ`:** **Stateful Firewall** tracks active connections in a state table and auto-permits valid return traffic (always ON!); **Stateless Firewall** checks static `ACLs` packet-by-packet. **Whitelist (Allowlist)** = default-deny, permit approved only (more secure) vs. **Blacklist (Blocklist)**. Place public web/mail servers in a **Demilitarized Zone (`DMZ`) / Screened Subnet**.
  * **Discovery & Management:** **Link Layer Discovery Protocol (`LLDP`)** (vendor-neutral) / **Cisco Discovery Protocol (`CDP`)** advertise switch/port info to Layer 2 neighbors. **Quality of Service (`QoS`)** prioritizes latency-sensitive `VoIP`/video ahead of bulk downloads.
  * **Software-Defined Networking (`SDN`):** Decouples the Control Plane from individual switches/routers into a centralized programmable **SDN Controller**.
  * **Proxy Servers & Load Balancers:** **Forward/Caching Proxy** filters URLs (`WPAD`) and caches repeated web downloads at `LAN` speed; **Reverse Proxy / Load Balancer** terminates `TLS`, hides backend server `IPs`, and distributes traffic across server pools.

---

## Objective 2.3 — Wireless Networking (`802.11`), Antennas & `SOHO` Hardening

| IEEE Standard | Marketing Name | Band(s) | Max Theoretical Speed | Key Exam Anchors |
| :--- | :--- | :--- | :--- | :--- |
| **`802.11a` / `b` / `g`** | Legacy | `5` / `2.4` / `2.4 GHz` | `54` / `11` / `54 Mbps` | `2.4 GHz` penetrates walls better but is heavily crowded. |
| **`802.11n`** | **Wi-Fi 4** | `2.4 & 5 GHz` | `600 Mbps` | Introduced **`MIMO`** & channel bonding *(🟢 avoid `40 MHz` on `2.4 GHz`—causes interference!)*. |
| **`802.11ac`** | **Wi-Fi 5** | **`5 GHz` ONLY** | `~6.9 Gbps` | Downlink **`MU-MIMO`**; up to `24` non-overlapping `20 MHz` channels (leave `5 GHz` channel on Auto for **`DFS`** radar avoidance). |
| **`802.11ax`** | **Wi-Fi 6 / 6E** | `2.4 & 5` (`+6 GHz`) | **`9.6 Gbps`** | 🟡 Added **`OFDMA`** for high-density crowds! *(Hook: Wi-Fi **6** ↔ **9.6** Gbps!)* |
| **`802.11be`** | **Wi-Fi 7** | `2.4`, `5` & `6 GHz` | `~46 Gbps` | `320 MHz` channels + **Multi-Link Operation (`MLO`)**. |

* 🟡 **RF Spectrum, Antennas & Deployment Rules:**
  * **Industrial, Scientific, and Medical (`ISM`) Unlicensed Power Limit:** `1 Watt` (`1,000 mW`) max (typical `WAP` runs `~500 mW`). Non-overlapping `2.4 GHz` channels: **`1`, `6`, `11` ONLY!**
  * **Antennas:** **Omnidirectional (Dipole)** = `360°` horizontal donut ("rubber ducky"); **Directional** = **Yagi** (medium-to-long boom) & **Parabolic Dish** (long-distance point-to-point).
  * 🔴 **Bottleneck & Security Traps:** Client speed is capped by the slower of the `WNIC` or `WAP`. **Run a Wireless Site Survey FIRST** (Wi-Fi Analyzer) and **NEVER plug an unconfigured `WAP` into a live corporate `LAN`**—configure it offline first! Plan `15%–20%` cell overlap for roaming.
  * 🔵 **Client Profile Rule:** If a remembered Wi-Fi network fails after a password/security change, **"Forget the Network"** and reconnect fresh!
* 🟢 **`SOHO` Router Hardening & Static IP Checklist (PBQ Goldmine!):**
  1. Configure **offline first** via Ethernet; change default admin password; disable **WAN Remote Management**, **`WPS`**, and **`UPnP`**.
  2. Enable **`WPA3-Personal`** (or **`WPA2-Personal AES/CCMP`** for legacy IoT/printers—🔴 never `WEP`/`TKIP`).
  3. Enable an isolated **Guest Network**; reserve low single-digit/early IPs (e.g., `.1`–`.50`) for static servers/printers (`DC01`) and start the `DHCP` pool above them (or set `DHCP` Exclusions).
  4. **Port Forwarding + Dynamic `DNS` (`DDNS`):** Maps an incoming `WAN` port to an internal `LAN` host even when residential ISP public `IPs` change; **Port Triggering** dynamically opens temporary inbound return ports triggered by outbound sessions (like `FTP 21`).

---

## Objective 2.4 & 2.5 — `DNS`, `DHCP`, `IPv4`/`IPv6`, `NAT` & `VPN`

* 🟡 **`DNS` Hierarchy & Local Resolution Order:**
  * **Hierarchy (Right-to-Left):** `13` Logical **Root Server** clusters (`A`–`M`, Anycast) → **Top-Level Domain (`TLD`)** (`.com`, `.org`, `.gov`) → **Authoritative Name Server**.
  * **Local Resolution Order:** `1.` Local `DNS` Resolver Cache (`RAM`) → `2.` Local `hosts` file (`C:\Windows\System32\drivers\etc\hosts` / `/etc/hosts`) → `3.` Configured `DNS` Server.
  * **Records:** **`A`** (`IPv4`), **`AAAA`** (`IPv6`), **`CNAME`** (alias), **`MX`** (mail server—lower priority # preferred first), **`PTR`** (reverse `IP`→name), **`TXT`** (**`SPF`**, **`DKIM`**, **`DMARC`** anti-spoofing!).
* 🟡 **`DHCP` `DORA`, Leases & Relays:**
  * **`DORA`:** Discover (`255.255.255.255` `UDP 67`) → Offer (`UDP 68`) → Request → Acknowledge.
  * **Timers:** Renew at **`50%` (`T1`)**, Rebind at **`87.5%` (`T2`)** | **Reservation:** Fixed `IP` tied to `48-bit` `MAC` | **Relay Agent (`ip helper-address`):** Forwards `DHCP` broadcasts across Layer 3 routers.
* 🟡 **Hexadecimal, `IPv4` Private/Special Ranges & `NAT`:**
  * **Hex (Base-16):** `0–9`, `A–F` (`10–15`); `1` hex char = `4 bits` (1 nibble); `2` hex chars = `8 bits` (`1 byte` = `0–255`). First `24 bits` (6 hex digits) of a `48-bit` `MAC` = **Organizationally Unique Identifier (`OUI`)**.
  * **Private `IPv4` (`RFC 1918` — Translated via `NAT`/`PAT`):** Class A `10.0.0.0/8`, Class B `172.16.0.0/12` (`172.16`–`172.31`), Class C `192.168.0.0/16` (`/24` = `255.255.255.0` = `254` usable hosts).
  * **Special Ranges:** Loopback `127.0.0.1` (`::1`) | **`APIPA`** `169.254.0.0/16` (`255.255.0.0`) | **Class D (`224–239`)** = Multicast | **Class E (`240–255`)** = Experimental.
* 🟡 **`IPv6` (`128-bit` — Native `IPsec`, Zero `NAT`) & `MAC` Trap:**
  * 8 groups (hextets) of 4 hex chars (`2001:0db8:0000:0000:0000:ff00:0042:8329` → `2001:db8::ff00:42:8329`). Rules: Omit leading zeros; use **`::` ONLY ONCE per address!**
  * **`fe80::/10`** = **Link-Local Unicast** (🔴 NOT a `48-bit` `MAC` address!) | **`2000::/3`** = Global Unicast | **`SLAAC`** = Stateless auto-config without `DHCPv6` | Migration: **Dual-Stack** or Tunneling (`6to4`, `Teredo`).
* 🟡 **Virtual Private Networks (`VPNs`):** **Client (Remote-Access `VPN`)** vs. **Site-to-Site Hardware `VPN` Router**. **Full Tunneling** routes 100% of traffic through the corporate tunnel (max security); **Split Tunneling** routes *only* corporate traffic through the tunnel while sending public web traffic straight out the local ISP (saves corporate bandwidth).

---

## Objective 2.6, 2.7 & 2.8 — ISP Tiers, Broadband, `SAN` vs. `NAS`, Structured Cabling & Field Tools

* 🟡 **ISP Tiers & Network Operations Center (`NOC`):** **Tier 1** owns global fiber backbones & peers settlement-free (pays zero transit); **Tier 2** regional ISPs peer locally & buy transit from Tier 1; **Tier 3** local last-mile ISPs serve homes/businesses.
* 🟡 **Broadband & Demarcation:**
  * **Fiber (`ONT`)** (highest symmetrical speeds, `EMI`-immune) | **Cable (`DOCSIS` over `RG-6` `F-Type`)** | **`DSL` (`RJ-11` over `POTS`)**: **`ADSL`** (faster download) vs. **`SDSL`** (equal up/down), requires `DSL` microfilters on phones, uses **`PPPoE`** auth, distance limit **`~18,000 ft` (`~3.4 mi`)** from **`CO`/`DSLAM`** | **Satellite** (Geostationary high latency vs. `LEO`/Starlink low latency) | **Cellular (`4G/5G`)** & **`WISP`** (fixed wireless line-of-sight).
  * **Structured Cabling:** **Demarcation Point (`Demarc` / `NID`)** = ISP/customer legal boundary; **Main Distribution Frame (`MDF`)** = core wiring closet; **Intermediate Distribution Frame (`IDF`)** = secondary floor closets; **Patch Panel** terminates solid-core horizontal runs into **`110` blocks** (`66` blocks = legacy analog voice/PBX).
* 🟡 **Storage Area Network (`SAN`) vs. Network-Attached Storage (`NAS`):**
  * **`NAS`:** File-level appliance on standard `LAN` (`SMB`/`NFS`).
  * **`SAN`:** Dedicated high-speed **block-level** storage fabric seen by servers as a local drive—uses **Host Bus Adapters (`HBAs`)**, **Fibre Channel (`FC`)** switches (or **`iSCSI`** on `TCP 3260`), and `RAID` disk arrays.
* 🟡 **Network Types & Field Tools:** `PAN`, `LAN`, `WLAN`, `SAN`, `MAN`, `WAN` | **Crimper** (`RJ-45`), **Punchdown Tool** (`110`/`66`), **Cable Tester** (opens/shorts/split pairs), **Tone Generator & Probe ("Fox and Hound")** (traces unlabeled cables), **Loopback Plug** (`TX`→`RX` standalone `NIC` check), **Network Tap**, **Wi-Fi Analyzer**, and **Optical Power Meter / `OTDR`** (measures fiber `dB` loss & exact break distance).

### 🛠️ Ticket `C1-002` — Lab (Domain 2): Dual-Stack `IPv4`/`IPv6`, Open "Window" Ports & `DNS` Audit (`HOST-7440`)
```powershell
Get-NetIPConfiguration | Select-Object InterfaceAlias, IPv4Address, IPv6LinkLocalAddress, IPv4DefaultGateway, DNSServer
Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess, @{Name="App";Expression={(Get-Process -Id $_.OwningProcess).ProcessName}} | Sort-Object LocalPort | Select-Object -First 15 | Format-Table -AutoSize
Resolve-DnsName google.com -Type A, AAAA, MX, TXT | Select-Object Name, Type, IPAddress, NameExchange | Format-Table -AutoSize
```
