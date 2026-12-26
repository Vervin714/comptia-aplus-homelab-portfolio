# 🌐 CompTIA A+ Core 1 (`220-1201`) — Domain 2: Networking Complete Study Guide (Objectives 2.1 – 2.8)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-1\Core1_Domain2_Networking.md`
>
> **Exam Weight:** **23% of the Core 1 (`220-1201`) Examination**
>
> **Coverage:** Ports & Protocols (`TCP`/`UDP`), Switches/Routers/Firewalls, Wi-Fi Standards, Network Services (`DNS`/`DHCP`), `IPv4`/`IPv6`/`CIDR`, Internet Types & Field Tools

### 4-Color Study Key
* 🔴 **Red** — Safety Warnings & Exam Traps (cleartext protocols, `APIPA`, `2.4 GHz` channel overlap, `MAC` vs. `IPv6`)
* 🟡 **Yellow** — Must-Memorize Numbers, Specifications, Ports & Acronyms (every CompTIA port, Wi-Fi speeds, cable limits)
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes (`DHCP` failures, missing `AAAA` records, blocked `TCP 53`)
* 🟢 **Green** — Pro Tips & Best Practices (`SOHO` hardening, real-world Help Desk triage)

---

## Objective 2.1 — Common Ports & Protocols (`TCP` vs. `UDP`)

* 🟡 **Transmission Control Protocol (`TCP`) vs. User Datagram Protocol (`UDP`):**
  * **`TCP` (Connection-Oriented):** Uses a **3-way handshake** (`SYN`, `SYN-ACK`, `ACK`), sequencing, error checking, and retransmissions for guaranteed delivery (web, email, file transfers, remote admin).
  * **`UDP` (Connectionless):** Lightweight "fire-and-forget" delivery with zero handshakes or retries—best for low-latency real-time traffic (`VoIP`, live video, `DHCP`, `SNMP`, standard `DNS` queries).

| Port(s) | Protocol (`TCP`/`UDP`) | Full Name & High-Yield Exam Role |
| :--- | :--- | :--- |
| **`20` / `21`** | `TCP` | **File Transfer Protocol (`FTP`):** Port `21` = Control/commands; Port `20` = Data transfer (🔴 unencrypted!). |
| **`22`** | `TCP` | **Secure Shell (`SSH`) / `SFTP` / `SCP`:** Encrypted remote Linux CLI & secure file transfer (replaces Telnet/`FTP`). |
| **`23`** | `TCP` | **Telnet:** 🔴 Unencrypted legacy remote CLI—never use in production! |
| **`25`** | `TCP` | **Simple Mail Transfer Protocol (`SMTP`):** Unencrypted mail server routing (use `465`/`587` for encrypted client sending). |
| **`53`** | **`TCP` & `UDP`** | **Domain Name System (`DNS`):** 🟡 `UDP 53` = standard hostname queries; **`TCP 53` = DNS zone transfers** & large responses! |
| **`67` / `68`** | `UDP` | **Dynamic Host Configuration Protocol (`DHCP`):** `67` = Server, `68` = Client (automatic `IP` leases via `DORA`). |
| **`80`** | `TCP` | **Hypertext Transfer Protocol (`HTTP`):** Unencrypted web browsing. |
| **`110` / `995`** | `TCP` | **Post Office Protocol v3 (`POP3` / `POP3S`):** Downloads email locally (`995` = `SSL`/`TLS` encrypted). |
| **`123`** | `UDP` | **Network Time Protocol (`NTP`):** Synchronizes system clocks (critical for Kerberos & logs!). |
| **`137`–`139`** | `TCP`/`UDP` | **Network Basic Input/Output System (`NetBIOS`):** Legacy Windows name resolution & file sharing. |
| **`143` / `993`** | `TCP` | **Internet Message Access Protocol (`IMAP` / `IMAPS`):** Syncs email folders across devices (`993` = `SSL`/`TLS` encrypted). |
| **`161` / `162`** | `UDP` | **Simple Network Management Protocol (`SNMP`):** `161` = Monitoring queries; `162` = Alert traps (use **`SNMPv3`** for encryption!). |
| **`389` / `636`** | `TCP` | **Lightweight Directory Access Protocol (`LDAP` / `LDAPS`):** Queries Active Directory (`636` = encrypted). |
| **`443`** | `TCP` | **Hypertext Transfer Protocol Secure (`HTTPS`):** Encrypted web traffic over **Transport Layer Security (`TLS`)**. |
| **`445`** | `TCP` | **Server Message Block (`SMB`) / `CIFS`:** Modern Windows file & printer sharing directly over `TCP/IP`. |
| **`3389`** | `TCP`/`UDP` | **Remote Desktop Protocol (`RDP`):** Encrypted Windows remote desktop graphical session. |

---

## Objective 2.2 — Networking Hardware Devices

* 🟡 **Core Infrastructure Devices:**
  * **Router (Layer 3):** Connects *different* networks (e.g., corporate `LAN` to `WAN`/Internet) using `IP` addresses and routing tables; breaks up **broadcast domains**.
  * **Switch (Layer 2 — Managed vs. Unmanaged):** Connects devices on the same `LAN` using **Media Access Control (`MAC`)** addresses; **every port is its own collision domain** (all ports share 1 broadcast domain unless segmented with **Virtual Local Area Networks (`VLANs`)** on a Managed Switch!).
  * **Hub (Layer 1 — Legacy):** Dumb multiport repeater that blasts traffic out every port—1 shared collision domain (half-duplex; obsolete!).
  * **Wireless Access Point (`WAP`):** Bridges wireless Wi-Fi clients onto the wired Ethernet network.
  * **Firewall (Hardware or Software):** Filters inbound/outbound traffic via Access Control Lists (`ACLs`) / stateful inspection.
  * **Modem / Optical Network Terminal (`ONT`):** Cable modem converts coaxial **Data Over Cable Service Interface Specification (`DOCSIS`)** signals to Ethernet; `ONT` converts fiber-optic light signals to Ethernet.
  * **Patch Panel:** Passive Layer 1 punchdown termination board organizing permanent wall-jack runs cleanly before short patch cables connect to switches.
  * **Power over Ethernet (`PoE`) Switch / Injector:** Delivers both data and `DC` electrical power over Cat 5e/6 Ethernet to ceiling `WAPs`, `VoIP` phones, and security cameras (`802.3af` `PoE` = `15.4 W`; `802.3at` `PoE+` = `30 W`; `802.3bt` `PoE++` = `60–100 W`).
  * **Software-Defined Networking (`SDN`):** Separates the centralized network control plane from physical switches/routers for programmatic cloud/enterprise management.

---

## Objective 2.3 — Wireless Networking Standards (`802.11`) & `SOHO` Hardening

| IEEE Standard | Marketing Name | Frequency Band(s) | Max Theoretical Speed | Key Exam Anchors |
| :--- | :--- | :--- | :--- | :--- |
| **`802.11a`** | Legacy | `5 GHz` | `54 Mbps` | Shorter range, less interference than `2.4 GHz`. |
| **`802.11b` / `g`** | Legacy | `2.4 GHz` | `11 Mbps` / `54 Mbps` | Long range, crowded `2.4 GHz` band. |
| **`802.11n`** | **Wi-Fi 4** | `2.4 GHz` & `5 GHz` | `600 Mbps` | Introduced **Multiple Input, Multiple Output (`MIMO`)** & channel bonding. |
| **`802.11ac`** | **Wi-Fi 5** | **`5 GHz` ONLY** | `~6.9 Gbps` | Added **Downlink Multi-User `MIMO` (`MU-MIMO`)**. |
| **`802.11ax`** | **Wi-Fi 6 / 6E** | `2.4 & 5 GHz` (`6E` adds `6 GHz`) | **`9.6 Gbps`** | 🟡 Added **Orthogonal Frequency-Division Multiple Access (`OFDMA`)** for crowded high-density venues! *(Hook: Wi-Fi **6** ↔ **9.6** Gbps!)* |
| **`802.11be`** | **Wi-Fi 7** | `2.4`, `5` & `6 GHz` | `~46 Gbps` | `320 MHz` channels + **Multi-Link Operation (`MLO`)**. |

* 🟡 **Non-Overlapping `2.4 GHz` Channels (North America):** **Channels `1`, `6`, and `11` ONLY!** *(If neighbors broadcast on 1 and 11, always pick Channel `6`!)*
* 🟡 **Long-Range Wireless & `IoT`:** **Radio-Frequency Identification (`RFID`)**, **Near Field Communication (`NFC`)**, **Bluetooth**, **Zigbee / Z-Wave** (low-power smart-home mesh networks), and **Long-Range Fixed Wireless** (directional line-of-sight antennas).
* 🟢 **`SOHO` Router Hardening Checklist (PBQ Goldmine!):**
  1. Change the factory default Administrator password immediately.
  2. Disable **WAN Remote Management** (blocks internet login attempts to your router!).
  3. Disable **Wi-Fi Protected Setup (`WPS`)** (vulnerable to PIN brute force).
  4. Enable **`WPA3-Personal`** (or **`WPA2-Personal AES/CCMP`** if legacy IoT/printers cannot run `WPA3`—🔴 NEVER use `WEP` or `TKIP`!).
  5. Isolate guests onto a separate Guest `SSID` / `VLAN` and size your `DHCP` pool so it never overlaps static IPs (like printers or `DC01`).

---

## Objective 2.4 & 2.5 — Network Services (`DNS`, `DHCP`, `VLAN`, `VPN`) & `IP` Addressing

* 🟡 **Essential `DNS` Resource Records:**
  * **`A` Record:** Maps a hostname to a `32-bit` **`IPv4`** address (`dc01.homelab.local` → `192.168.0.233`).
  * **`AAAA` ("Quad-A") Record:** Maps a hostname to a `128-bit` **`IPv6`** address.
  * **`MX` (Mail Exchange) Record:** Directs incoming domain emails to the organization's mail server(s).
  * **`TXT` (Text) Record:** Holds domain verification and email anti-spoofing records: **Sender Policy Framework (`SPF`)** (authorized sending IPs), **DomainKeys Identified Mail (`DKIM`)** (cryptographic email signatures), and **Domain-based Message Authentication, Reporting, and Conformance (`DMARC`)** (enforcement policy if `SPF`/`DKIM` fail!).
  * **`CNAME` (Canonical Name):** Alias pointing one hostname to another | **`PTR` (Pointer):** Reverse lookup (`IP` → hostname).
* 🟡 **Enterprise Network Servers:** `DHCP` (`DORA`: Discover → Offer → Request → Acknowledge; supports **Reservations** tying a fixed `IP` to a device's `MAC` address and **Leases**), **Authentication, Authorization, and Accounting (`AAA`)** (`RADIUS`/`TACACS+`), **Syslog** (centralized network log collector), **Proxy Server** (web filtering/caching), **Spam Gateway**, **Unified Threat Management (`UTM`)**, and **Load Balancer**.
* 🟡 **Private `IPv4` Ranges (`RFC 1918` — Non-Routable on Public Internet; Translated via Network Address Translation (`NAT`)):**
  * **Class A:** `10.0.0.0` – `10.255.255.255` (`/8` • `255.0.0.0`)
  * **Class B:** `172.16.0.0` – `172.31.255.255` (`/12` • `255.240.0.0`)
  * **Class C:** `192.168.0.0` – `192.168.255.255` (`/16` or `/24` • `255.255.255.0` = `254` usable hosts)
  * **Loopback:** `127.0.0.1` (`IPv4`) / `::1` (`IPv6`) | **`APIPA`:** `169.254.0.0/16` (`255.255.0.0` — means `DHCP` failed!).
* 🔴 **`IPv6` vs. `MAC` Address Trap (High-Yield Catch!):**
  * **48-bit `MAC` Address (Layer 2):** 6 pairs of hex digits separated by hyphens or colons (`00-1A-2B-3C-4D-5E`).
  * **128-bit `IPv6` Address (Layer 3):** 8 groups of 4 hex digits separated by colons (`::` compresses consecutive zeros once):
    * **`fe80::/10`** = **Link-Local Unicast** (auto-assigned on every `IPv6` interface for local subnet comms—NOT a `MAC` address!).
    * **`2000::/3`** = Global Unicast (public routable `IPv6`, e.g., `2001:0db8:...`).

---

## Objective 2.6, 2.7 & 2.8 — Internet Types, Network Topologies & Field Tools

* 🟡 **Internet Connection Types:** **Fiber Optic** (highest symmetrical speeds, immune to Electromagnetic Interference (`EMI`)), **Cable (`DOCSIS` over `RG-6` Coax)** (high download, shared neighborhood node), **Digital Subscriber Line (`DSL`)** (legacy phone lines, speed drops with distance), **Satellite** (rural coverage; Geostationary = high latency vs. Low Earth Orbit (`LEO` / Starlink) = low latency), **Cellular (`4G/5G`)**, and **Wireless Internet Service Provider (`WISP`)**.
* 🟡 **Network Types:** **Personal Area Network (`PAN`)** (Bluetooth), **Local Area Network (`LAN`)** (single office/home), **Wireless `LAN` (`WLAN`)**, **Storage Area Network (`SAN`)** (high-speed block storage network), **Metropolitan Area Network (`MAN`)** (citywide), **Wide Area Network (`WAN`)** (interconnected sites across states/countries).
* 🟡 **Must-Know Network Field Tools (PBQ Favorites!):**
  * **Crimper:** Attaches `RJ-45` (`8P8C`) plugs onto stranded twisted-pair patch cables.
  * **Punchdown Tool:** Seats solid-core Cat 5e/6 wires into **`110` patch panel** or wall-jack **Insulation-Displacement Connector (`IDC`)** blocks and trims excess lead.
  * **Cable Tester:** Verifies pin-to-pin wire map, continuity, opens, shorts, and split pairs (e.g., catches a bad pair dropping Gigabit down to `100 Mbps`).
  * **Tone Generator & Probe ("Fox and Hound"):** Injects an audio tone at a wall jack so you can trace an **unlabeled wire** inside a messy server closet.
  * **Loopback Plug:** Routes a port's Transmit (`TX`) pins straight into Receive (`RX`) pins to verify standalone `NIC` hardware health without a switch.
  * **Network Tap:** Hardware splitter copying live wire traffic to a packet analyzer (`Wireshark`) without dropping frames.
  * **Wi-Fi Analyzer:** Inspects signal strength (`dBm`), channel congestion, and neighboring `SSIDs`.

### 🛠️ Ticket `C1-002` — Lab (Domain 2): Dual-Stack `IPv4`/`IPv6`, `DNS` & Live Port Audit (`HOST-7440`)
```powershell
# Inspect both IPv4 & IPv6 link-local (fe80::) bindings alongside MAC addresses and test live DNS records
Get-NetIPAddress | Where-Object {$_.InterfaceAlias -match "Wi-Fi|Ethernet" -and $_.IPAddress -notmatch "^127"} | Select-Object InterfaceAlias, AddressFamily, IPAddress, PrefixLength | Format-Table -AutoSize
Resolve-DnsName google.com -Type A, AAAA, MX, TXT | Select-Object Name, Type, IPAddress, NameExchange | Format-Table -AutoSize
```
