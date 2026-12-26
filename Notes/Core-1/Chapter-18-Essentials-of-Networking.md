# 📚 Chapter 18: Essentials of Networking (Lessons 67–74 | Core 1 — 220-1201)

### Color-Code Key
* 🔴 **Red** — Safety Warnings & Exam Traps
* 🟡 **Yellow** — Must-Memorize Numbers, Formulas & Acronyms
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes
* 🟢 **Green** — Pro Tips & Best Practices

## Lesson 67: Introduction to Networking (Objective 2.7)
* **Client-Server vs. Peer-to-Peer (P2P):** Dedicated servers provide centralized authentication/resources vs. decentralized workgroups where every host is both client and server.
* **Ethernet Frame & FCS (Frame Check Sequence):** Layer 2 frame carrying Destination **MAC (Media Access Control)**, Source MAC, Payload, and an **FCS** Cyclic Redundancy Check trailer that drops corrupted frames.
* **MAC Address vs. IP (Internet Protocol) Address:** **MAC** = burned-in `48-bit` physical NIC (Network Interface Card) address; **IP** = logical Layer 3 address used for routing.
* **WAP (Wireless Access Point):** Bridges wireless Wi-Fi (Wireless Fidelity) devices onto a wired **LAN (Local Area Network)**.
* **Network Scopes:** **PAN (Personal Area Network)** (`~10m` Bluetooth/NFC/USB), **LAN** (single building), **WLAN (Wireless LAN)**, **CAN (Campus Area Network)** (multiple buildings), **MAN (Metropolitan Area Network)** (city/metro), **WAN (Wide Area Network)** (dispersed sites/ISP), **SAN (Storage Area Network)** (dedicated block-level storage network).

## Lesson 68: Hubs vs. Switches & PoE (Objective 2.1)
* **Hub (Layer 1 Repeater):** Copies frames and floods them out **all** ports; unintended machines ignore frames with the wrong MAC address; **total data throughput is shared** across all attached devices (half-duplex, 1 collision domain).
* **Switch (Layer 2):** Maintains a **registry (CAM — Content Addressable Memory table) of MAC addresses** for attached devices and makes direct point-to-point connections between ports (full-duplex, dedicated bandwidth and 1 collision domain per port).
* **PoE (Power over Ethernet):** `802.3af` (`15.4W`), `802.3at` PoE+ (`30W`), `802.3bt` PoE++ (`60W–100W`).

## Lesson 69: Hexadecimal Numbering (Objective 2.1 & 2.5)
* **Base-16 (`0–9`, `A–F`):** `1` hex character = `4 bits` (nibble); `2` hex characters = `8 bits` (`1 byte`). Used in `48-bit` MAC addresses (`12` hex digits) and `128-bit` IPv6 (Internet Protocol version 6) addresses (`32` hex digits).

## Lesson 70: WANs, Routers, Modems & ONTs (Objective 2.1 & 2.7)
* **Router (Layer 3):** Routes packets between logical IP networks, acts as the Default Gateway, and blocks Layer 2 broadcasts.
* **Modems & ONTs:** **DOCSIS (Data Over Cable Service Interface Specification)** Cable Modem (coax), **DSL (Digital Subscriber Line)** Modem (phone lines), **ONT (Optical Network Terminal)** (converts ISP fiber light to Ethernet).

## Lesson 71: Cables and Connectors (Objective 2.2)
* **Twisted-Pair (`100 m` / `328 ft` max):** Twisting wire pairs cancels crosstalk and EMI (Electromagnetic Interference) so signals travel farther cleanly. **Cat 5** (`100 Mbps`), **Cat 5e** (`1 Gbps`), **Cat 6** (`1 Gbps` / `10 Gbps` to `55 m`), **Cat 6A** (`10 Gbps` to `100 m`), **Cat 8** (`40 Gbps` to `30 m`).
* **Fire & Burial Ratings:** 🔴 **Plenum (`CMP`)** low-smoke fire-retardant jacket for drop-ceiling air spaces; **Riser (`CMR`)** for vertical shafts; **Direct-Buried** waterproof UV-resistant jacket for underground runs without conduit.
* **Coaxial & Fiber:** **RG-6** (`75 Ω`, F-type, DOCSIS), **RG-59** (`75 Ω`, CCTV), **RG-58** (`50 Ω`, **BNC** connector, legacy Thinnet). **Single-Mode Fiber (SMF)** (`8.3–10 µm`, laser, yellow, km/miles) vs. **Multi-Mode Fiber (MMF)** (`50/62.5 µm`, LED, orange/aqua, `300–550 m`).

## Lesson 72: Crimping Cables & Pinouts (Objective 2.2)
* **RJ45 (`8P8C`) & CAT Ratings:** 🔴 RJ45 crimp connectors carry **CAT ratings** (`Cat 5e`, `Cat 6`, `Cat 6A`)—match the plug rating to the cable gauge/category.
* **TIA/EIA-568A vs. 568B:** Only **Green (`1, 2`)** and **Orange (`3, 6`)** swap between `A` and `B`. Same standard both ends = **Straight-Through**; `568A` + `568B` = **Crossover**.

## Lesson 73: Structured Cabling & Distribution Rooms (Objective 2.2 & 2.7)
* **MDF (Main Distribution Frame) & IDF (Intermediate Distribution Frame):** Central primary distribution room (**MDF**) connected to secondary floor distribution rooms (**IDF**).
* **Racks (`U`):** Standard `19-inch` racks measure height in **Rack Units (`U`)** (`1U = 1.75 inches`).
* **Horizontal Run, Patch Panel & Patch Cables:** Solid-core **horizontal runs** (`90 m` max) terminate on the back of rack-mounted **patch panels** (`110` punch-down), while flexible **patch cables** (`10 m` combined max) link patch panels to switches.

## Lesson 74: Network Card & Physical Layer Troubleshooting (Objective 5.5)
* **NIC Speed & Duplex:** **Half-Duplex** (one-way) vs. **Full-Duplex** (simultaneous two-way). Avoid duplex mismatches by keeping Auto-Negotiation enabled on both ends.
* **Wake-on-LAN (WoL) & Magic Packet:** NIC stays powered on standby to boot a sleeping/off PC upon receiving a **Magic Packet** (`FF:FF:FF:FF:FF:FF` + target MAC address repeated `16` times).
* **NIC LEDs:** **Link Light** (solid = valid Layer 1 physical link), **Activity Light** (blinking = frames transmitting/receiving), **Speed Light** (color indicates `10`/`100`/`1000 Mbps` negotiated rate).
* **Diagnostic Tools:** **Cable Tester** (continuity/pinout), **Fox and Hound** (tone generator + inductive probe to trace unlabeled cables), **MicroScanner** (length, pinout, PoE, fault distance), **TDR / OTDR** (Time-Domain Reflectometer measuring distance to copper/fiber breaks), and **Loopback Plug/Cable** (`Tx` wired to `Rx` to test NIC transceiver hardware).
