# 📚 Chapter 19: TCP/IP Basics (Lessons 75–81 | Core 1 — 220-1201)

### Color-Code Key
* 🔴 **Red** — Safety Warnings & Exam Traps
* 🟡 **Yellow** — Must-Memorize Numbers, Formulas & Acronyms
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes
* 🟢 **Green** — Pro Tips & Best Practices

## Lesson 75: Introduction to TCP/IP, Protocols & PDUs (Objectives 2.5 & 2.7)
* **Protocol:** Agreed-upon set of rules and standards governing how devices format, transmit, and receive network data.
* **PDU (Protocol Data Unit) Encapsulation Hierarchy:**
  * **Layer 4 (Transport):** **TCP (Transmission Control Protocol) Segment** or **UDP (User Datagram Protocol) Datagram** (uses **Port Numbers** to reach the exact application).
  * **Layer 3 (Network):** **IP Packet** (uses **IP Address** to reach the right destination computer).
  * **Layer 2 (Data Link):** **Ethernet Frame** (uses **MAC Address** for local switch delivery).
* **IPv4 (`32-bit` / 4 octets `0–255`):** Split into **Network ID** and **Host ID** via **Subnet Mask** / **CIDR (Classless Inter-Domain Routing)** (`/24` = `255.255.255.0`, `254` usable hosts). **Class A** (`1–126`), **Class B** (`128–191`), **Class C** (`192–223`).

## Lesson 76: Special IP Classes & Reserved IP Addresses (Objective 2.5)
* **Class D (`224.0.0.0 – 239.255.255.255`):** Reserved for **Multicasting**.
* **Class E (`240.0.0.0 – 255.255.255.255`):** Reserved for **Experimental / Research** use.
* **Multiplexing:** Combining multiple data streams over a single shared connection simultaneously (e.g., port multiplexing so one IP runs multiple apps at once).
* **RFC 1918 Private Ranges:** `10.0.0.0/8`, `172.16.0.0 – 172.31.255.255` (`/12`), `192.168.0.0/16`.
* **APIPA (Automatic Private IP Addressing) (`169.254.0.0/16`):** Self-assigned when DHCP fails (local link only, no Default Gateway/Internet).
* **Loopback (`127.0.0.0/8`, `127.0.0.1`):** Tests local TCP/IP stack without hitting the physical wire.

## Lesson 77: Network Address Translation (NAT) (Objectives 2.5 & 2.7)
* **Static NAT** (1-to-1), **Dynamic NAT** (Many-to-Many pool), and **PAT (Port Address Translation) / NAT Overload** (Many-to-One using unique source ports). **Port Forwarding** maps external WAN ports to internal private IPs.

## Lesson 78: Dynamic IP Addressing (DHCP) (Objectives 2.5 & 2.6)
* **DHCP (Dynamic Host Configuration Protocol) `DORA` Process:** **Discover** → **Offer** → **Request** → **Acknowledge** (`UDP 67/68`).
* **DHCP Reservation:** Ties a static IP to a `48-bit` MAC address inside DHCP; **DHCP Relay Agent** forwards DHCP broadcasts across routers.

## Lesson 79: IPv6 (Internet Protocol version 6) (Objective 2.5)
* **`128-bit` Hexadecimal (8 groups of 4 hex digits):** Omit leading zeros; use `::` zero compression **once** per address.
* **Prefixes:** **Global Unicast** (`2000::/3`), **Link-Local** (`fe80::/10`, mandatory on every IPv6 NIC), **Unique Local** (`fc00::/7`), **Loopback** (`::1/128`), **Multicast** (`ff00::/8`, no broadcasts in IPv6). **SLAAC (Stateless Address Autoconfiguration)** + **Dual-Stack**.

## Lesson 80: Port Numbers & The "Open Window" Concept (Objective 2.3)
* **IP vs. Port ("Open Window"):** An **IP address** gets packets to the **right computer**; a **Port number** acts like an **open window** delivering that data to the **right application**.
* **Key Ports:** `20/21` FTP, `22` SSH/SFTP, `23` Telnet (unencrypted), `25` SMTP, `53` DNS, `67/68` DHCP, `80` HTTP (unencrypted web), `110` POP3, `137–139` NetBIOS, `143` IMAP, `161/162` SNMP, `389` LDAP, `443` HTTPS (TLS), `445` SMB, `3389` RDP.

## Lesson 81: TCP, UDP, and ICMP (Objective 2.3)
* **TCP (TCP Segment):** Connection-oriented (`SYN` → `SYN-ACK` → `ACK`), reliable, ordered, `20-byte` header.
* **UDP (UDP Datagram):** Connectionless ("fire and forget"), fast, low overhead (`8-byte` header), no ACKs.
* **ICMP (Internet Control Message Protocol):** Layer 3 diagnostic protocol (`ping`, `tracert` using **TTL — Time to Live**); no TCP/UDP ports.
