# 🔐 CompTIA A+ Core 2 (`220-1202`) — Domain 2: Security Study Guide — Part 1 (Objectives 2.1 – 2.3 | Videos 26–35)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-2\Core2_Domain2_Security.md`
>
> **Exam Weight:** **25% of the Core 2 (`220-1202`) Examination** (Second-Highest Weighted Domain)
>
> **Videos Covered:** Professor Messer `220-1202` Playlist — Videos **26 through 35** (Objectives `2.1`, `2.2`, and `2.3`)

### 4-Color Study Key

* 🔴 **Red** — Safety Warnings & Exam Traps (broken encryption protocols, permission precedence pitfalls, physical bypasses)
* 🟡 **Yellow** — Must-Memorize Numbers, Specifications, Ports & Acronyms (`AAA`, `MFA`, `WPA3`, `802.1X`, `AD` ports)
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes (lockouts, firewall blocks, permission conflicts)
* 🟢 **Green** — Pro Tips & Best Practices (real-world SysAdmin hardening & interview gold)

---

## Objective 2.1 — Physical, Logical & Access Control Security (Videos 26–29)

### Video 26: Physical Security (`10:06`) & Video 27: Physical Access Security (`8:37`)

* 🟡 **Perimeter & Facility Controls:**
  * **Bollards:** Heavy reinforced steel/concrete posts blocking vehicles from ramming building entrances or server rooms.
  * **Fencing, Lighting & Signage:** Deterrent barriers and bright illumination preventing hidden approaches around facilities.
  * **Closed-Circuit Television (`CCTV`) / Video Surveillance:** Deters intruders and records forensic video evidence (monitor entrances, **Main Distribution Frames (`MDFs`)**, and **Intermediate Distribution Frames (`IDFs`)**).
  * **Motion Sensors, Alarm Systems & Security Guards:** Real-time physical intrusion detection and human response.
* 🟡 **Entryway & Anti-Tailgating Controls:**
  * **Access Control Vestibule (formerly called a Mantrap):** Double-door interlocking entry chamber where Door 1 must fully close and lock before Door 2 unlocks—specifically engineered to stop **Tailgating** (unauthorized person slips in behind an authorized employee without their knowledge) and **Piggybacking** (authorized employee knowingly holds the door open to be polite).
  * **Badge Readers, Smart Cards & Radio-Frequency Identification (`RFID`) / Near Field Communication (`NFC`) Key Fobs:** Electronic door credentials with audit logs of *who* entered *when*.
  * **Biometric Readers:** Fingerprint, palm vein, iris, or facial recognition locks for high-security server rooms.
  * **Door Locks & Cipher/Keypad Locks:** Traditional keys, electronic strike locks, and programmable PIN pads (change shared codes immediately when staff leave!).
  * **Visitor Logs & Mandatory Escorts:** Visitors sign in with government ID, wear high-visibility temporary badges, and remain escorted inside secure areas.
* 🟡 **Workstation & Hardware Physical Protection:**
  * **Equipment Locks (Kensington Cable Locks):** Physically tether laptops, monitors, and docking stations to desks.
  * **Privacy Screens (Filters):** Polarized monitor filters blocking "shoulder surfing" from side angles in open offices or airplanes.
  * **Locked Server Racks & Environmental Controls:** Lock **Heating, Ventilation, and Air Conditioning (`HVAC`)** server closets (`MDF`/`IDF`) and secure backup tapes/drives inside fireproof safes.
* 🔴 **Classic Exam Trap:** Never confuse **Tailgating** (no consent—sneaking in) vs. **Piggybacking** (consent—holding the door politely). Both are defeated by **Access Control Vestibules**, turnstiles, and security awareness training!

### Video 28: Logical Security (`10:28`)

* 🟡 **Core Logical Security Principles:**
  * **Principle of Least Privilege:** Grant users, apps, and services *only* the minimum permissions required to perform their job—never assign permanent Local Administrator rights to daily user accounts!
  * **Zero Trust Architecture:** *"Never trust, always verify."* Every user, device, and network request is continuously authenticated and authorized—even if already inside the corporate Local Area Network (`LAN`).
  * **Access Control Lists (`ACLs`):** Explicit Allow/Deny permission tables attached to files, folders, and network routers/firewalls.
  * **Role-Based Access Control (`RBAC`):** Assign permissions to **Security Groups** (e.g., `SG_RemoteSupport_Lab`) rather than individual users—simplifies onboarding and offboarding.
* 🟡 **Technical Logical Defenses:**
  * **Network Segmentation & Virtual Local Area Networks (`VLANs`):** Isolate guest Wi-Fi, Internet of Things (`IoT`) devices, Voice over Internet Protocol (`VoIP`) phones, and servers so a single compromised laptop cannot move laterally.
  * **Firewalls, Intrusion Detection Systems (`IDS` — alerts only) & Intrusion Prevention Systems (`IPS` — actively blocks):** Inspect and filter network traffic.
  * **Antivirus (`AV`) & Endpoint Detection and Response (`EDR`):** Signature + behavioral endpoint threat detection.
  * **Encryption (Data at Rest vs. Data in Transit):** Protect stored drives (BitLocker/FileVault) and network traffic (**Transport Layer Security (`TLS`)**, **Virtual Private Network (`VPN`)**, **Secure Shell (`SSH`)**).
  * **Data Loss Prevention (`DLP`):** Stops sensitive data (Social Security Numbers (`SSNs`), credit cards) from leaving via email, Universal Serial Bus (`USB`) drives, or cloud uploads.
  * **Patch Management & Multifactor Authentication (`MFA`):** Close software vulnerabilities promptly and require multiple proofs of identity.

### Video 29: Authentication and Access (`12:05`)

* 🟡 **The `AAA` Framework:**
  * **Authentication:** Proving *who you are* (username + password, badge, fingerprint).
  * **Authorization:** Defining *what you are allowed to access* (file permissions, group memberships).
  * **Accounting:** Logging *what you did and when* (Security Event Logs, audit trails).
* 🟡 **Multi-Factor Authentication (`MFA`) — Know All 5 Factor Categories!**
  *(🔴 **Exam Trap:** Two passwords = single factor, NOT `MFA`! True `MFA` requires **2+ DIFFERENT categories** below!)*
  1. **Something You Know:** Password, Passphrase, Personal Identification Number (`PIN`), security question.
  2. **Something You Have:** Hardware security key (YubiKey / Fast Identity Online 2 (`FIDO2`)), Smart Card, Authenticator app **Time-Based One-Time Password (`TOTP`)** token, Short Message Service (`SMS`) code.
  3. **Something You Are (Inherence / Biometrics):** Fingerprint, retina/iris scan, facial recognition, voice pattern.
  4. **Somewhere You Are (Location):** Global Positioning System (`GPS`) geofencing, corporate `IP` address range.
  5. **Something You Do (Action):** Signature dynamics, typing cadence, unlock pattern gesture.
* 🟡 **Enterprise Identity & Single Sign-On (`SSO`) Protocols:**
  * **Single Sign-On (`SSO`):** Log in once and seamlessly access multiple corporate apps without re-entering credentials.
  * **Federation:** Extends `SSO` across *separate* organizations/cloud apps using **Security Assertion Markup Language (`SAML`)**, **Open Authorization (`OAuth`)**, or **OpenID Connect (`OIDC`)**.
  * **Kerberos (`TCP/UDP 88`):** Default ticket-based Active Directory (`AD`) authentication protocol using a **Key Distribution Center (`KDC`)** and time-stamped tickets (requires synchronized clocks via **Network Time Protocol (`NTP` — `UDP 123`)**!).
  * **Lightweight Directory Access Protocol (`LDAP` — `TCP 389`) & `LDAPS` (`TCP 636`):** Queries and modifies directory databases like Active Directory (`AD`).
  * **Remote Authentication Dial-In User Service (`RADIUS` — `UDP 1812/1813`):** Centralized `AAA` server commonly used for **Wi-Fi (`802.1X`)** and `VPN` authentication (encrypts password only).
  * **Terminal Access Controller Access-Control System Plus (`TACACS+` — `TCP 49`):** Cisco-originated `AAA` protocol heavily used for network router/switch admin logins (encrypts the entire packet payload and separates Authentication, Authorization, and Accounting).

### 🛠️ Ticket `C2-012` — Lab (Objective 2.1): Logical Security & Principle of Least Privilege Audit (`HOST-7440`)

```powershell
Get-LocalGroupMember -Group "Administrators" | Select-Object Name, ObjectClass, PrincipalSource | Format-Table -AutoSize
Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" | Select-Object EnableLUA, ConsentPromptBehaviorAdmin | Format-List
```

---

## Objective 2.2 — Windows Security & Active Directory (Videos 30–33)

### Video 30: Microsoft Defender Antivirus (`5:01`)

* 🟡 **Core Protections Built Into Windows Security:**
  * **Real-Time Protection:** Continuously scans files as they open, execute, or download.
  * **Cloud-Delivered Protection & Automatic Sample Submission:** Queries Microsoft's cloud threat intelligence in real time to stop zero-day malware before local definitions even update.
  * **Tamper Protection:** Prevents malware or rogue scripts from disabling Defender or turning off real-time scanning via the Registry or PowerShell.
  * **Controlled Folder Access (Ransomware Protection):** Whitelists trusted apps and blocks unauthorized executables from modifying protected folders (`Documents`, `Pictures`, `Desktop`).
  * **Scan Types:** **Quick Scan** (common malware hiding spots), **Full Scan** (every file and running program), **Custom Scan** (specific folder/drive), and **Microsoft Defender Offline Scan** (reboots outside Windows to remove entrenched rootkits!).
  * **Exclusions:** Exclude trusted lab/line-of-business folders cautiously (🔴 attackers love adding exclusions—audit them regularly!).

### Video 31: Windows Firewall (`5:20`)

* 🟡 **Key Security Points (Reinforces Obj. 1.7):**
  * **Windows Defender Firewall** separates policy strictly by **Domain**, **Private**, and **Public** profiles.
  * **Allow an App Through Firewall:** Quickest way to permit a trusted program without manually leaving raw ports wide open.
  * **Advanced Security (`wf.msc`):** Granular Inbound/Outbound rules, **Connection Security Rules (`IPsec`)**, and Firewall Monitoring logs.
  * **Notifications:** Alerts users when a newly launched program tries to listen on an inbound port.

### Video 32: Windows Security Settings (`12:45`)

* 🟡 **NTFS Permissions vs. Share Permissions (🔥 #1 Most Tested Permission Rule on CompTIA A+!):**
  * **New Technology File System (`NTFS`) Permissions:** Apply both **locally** (sitting at the keyboard) AND **over the network** (granularity: Full Control, Modify, Read & Execute, List Folder Contents, Read, Write).
  * **Share Permissions:** Apply **ONLY over the network** (simple: Full Control, Change, Read).
  * 🔴 **Golden Precedence Rules:**
    1. **Explicit Deny ALWAYS overrides Allow!**
    2. Across multiple group memberships within the *same* permission type, permissions are **cumulative** (most permissive Allow wins—unless an Explicit Deny exists).
    3. When combining **Share Permissions + `NTFS` Permissions** for a network user, the **MOST RESTRICTIVE** effective permission wins! *(Example: Share = Full Control + `NTFS` = Read → Network user gets **Read** only!)*
    4. **Move vs. Copy `NTFS` Rule:** **Copy** (anywhere) or **Move across different volumes** = inherits the *destination* folder's permissions. **Move within the SAME `NTFS` volume** = **retains original permissions!**
* 🟡 **Additional Windows Security Center Controls:**
  * **App & Browser Control (Microsoft Defender SmartScreen):** Blocks phishing URLs and untrusted/unsigned downloads.
  * **Device Security:** **Core Isolation / Memory Integrity** (Hypervisor-Protected Code Integrity (`HVCI`)), Security Processor (`TPM`), and Secure Boot.
  * **Account Protection:** Windows Hello, Dynamic Lock (automatically locks your PC when your paired Bluetooth phone walks away!).
  * **Local Security Policy (`secpol.msc` — Pro/Enterprise):** Password complexity, account lockout thresholds, and local audit policies.

### Video 33: Active Directory (`27:40`) — 🔥 Built Live on Bare-Metal `DC01`!

* 🟡 **Active Directory (`AD`) Logical Architecture:**
  * **Domain:** Core administrative and security boundary (your live `homelab.local`).
  * **Tree:** Group of domains sharing a contiguous Domain Name System (`DNS`) namespace (e.g., `sales.homelab.local` under `homelab.local`).
  * **Forest:** Top-level security boundary containing one or more trees sharing a common **Schema** and **Global Catalog**.
  * **Domain Controller (`DC`):** Windows Server hosting the Active Directory database (`NTDS.dit`) and authenticating logins (`DC01` at `192.168.0.233`).
  * **Organizational Unit (`OU`):** Logical container inside a domain used to organize users/computers/groups, delegate administration, and link **Group Policy Objects (`GPOs`)** (e.g., your `OU=HelpDesk-Lab`).
* 🟡 **Core Active Directory Services & Ports:**
  * **Domain Name System (`DNS` — `TCP/UDP 53`):** Mandatory! Clients use `_msdcs` Service (`SRV`) records to locate Domain Controllers.
  * **Kerberos (`TCP/UDP 88`)** | **Lightweight Directory Access Protocol (`LDAP` — `389` / `LDAPS` — `636`)** | **Server Message Block (`SMB` — `445` for `SYSVOL` Group Policy downloads)** | **Network Time Protocol (`NTP` — `UDP 123`)**.
* 🟡 **Group Policy Objects (`GPOs`) & Processing Order (`LSDOU`):**
  * Managed centrally via **Group Policy Management Console (`gpmc.msc`)**.
  * 🟡 **Memorize Processing Order — `LSDOU` (Last Applied Wins!):** **L**ocal → **S**ite → **D**omain → **O**rganizational **U**nit *(parent `OU` → child `OU`)*.
  * **Login Scripts, Home Folders & Folder Redirection:** Automatically map network drives, redirect `Documents`/`Desktop` to a central file server for automatic backup, or configure **Roaming Profiles** so user desktops follow them across workstations.
  * **Security Groups vs. Distribution Groups:** **Security Groups** assign permissions and access controls; **Distribution Groups** are strictly for email lists.
* 🔴 **Two Classic Help Desk & Exam Traps:**
  1. **Offboarding:** **Disable** departing accounts (`Disable-ADAccount`)—never immediately delete them (preserves `SID` audit history and file ownership!).
  2. **Account Lockouts:** Unlocking takes 5 seconds (`Unlock-ADAccount`), but always inspect **Security Event ID `4740`** on the **Primary Domain Controller (`PDC`) Emulator** to locate the offending device (often stale cached credentials in Windows Credential Manager or a smartphone mail app).

### 🛠️ Ticket `C2-013` — Lab (Objective 2.2): Defender Antivirus, NTFS Permissions & Active Directory Proof (`HOST-7440` + `DC01`)

```powershell
Get-MpComputerStatus | Select-Object AntivirusEnabled, RealTimeProtectionEnabled, IsTamperProtected, AntivirusSignatureLastUpdated | Format-List
icacls "C:\APlus-Portfolio"
```

---

## Objective 2.3 — Wireless Encryption & Authentication Methods (Videos 34–35)

### Video 34: Wireless Encryption (`Video 34/74`)

| Wireless Security Standard | Encryption Cipher | Security Verdict & Exam Anchors |
| :--- | :--- | :--- |
| **Wired Equivalent Privacy (`WEP`)** | Rivest Cipher 4 (`RC4` — weak `24-bit` Initialization Vector (`IV`)) | 🔴 **Completely broken & deprecated** — crackable in minutes; never deploy! |
| **Wi-Fi Protected Access (`WPA`)** | **Temporal Key Integrity Protocol (`TKIP`)** (still built on `RC4`) | 🔴 **Deprecated & weak** — interim bridge between `WEP` and `WPA2`. |
| **Wi-Fi Protected Access 2 (`WPA2`)** | **Advanced Encryption Standard (`AES`)** with **Counter Mode with Cipher Block Chaining Message Authentication Code Protocol (`CCMP`)** | 🟡 **Strong baseline standard** — required for legacy devices that cannot run `WPA3` (vulnerable to Key Reinstallation Attack (`KRACK`) if unpatched). |
| **Wi-Fi Protected Access 3 (`WPA3`)** | **`AES-GCMP-256`** + **Simultaneous Authentication of Equals (`SAE`)** handshake | 🟢 **Strongest current standard!** Blocks offline dictionary brute-force attacks, adds **Forward Secrecy**, and provides **Opportunistic Wireless Encryption (`OWE`)** on open public Wi-Fi! |

* 🟡 **Personal (`PSK`) vs. Enterprise (`802.1X`) Modes:**
  * **`WPA2-Personal` / `WPA3-Personal`:** Uses one shared **Pre-Shared Key (`PSK`)** passphrase (great for Small Office/Home Office (`SOHO`), terrible for large companies because firing one employee forces changing the password on every device!).
  * **`WPA2-Enterprise` / `WPA3-Enterprise`:** Uses **IEEE `802.1X`** backed by a **Remote Authentication Dial-In User Service (`RADIUS`)** server so every employee logs in with their own individual Active Directory (`AD`) credentials or digital certificate!
* 🔴 **Classic Wireless Traps:**
  * **Wi-Fi Protected Setup (`WPS`):** Always **disable `WPS`**—its 8-digit Personal Identification Number (`PIN`) can be brute-forced in hours.
  * **Hiding the Service Set Identifier (`SSID`) & Media Access Control (`MAC`) Filtering:** Neither provides real security (both are trivially sniffed/spoofed in seconds)—they are only minor administrative conveniences, never substitutes for `WPA2`/`WPA3` encryption.

### Video 35: Authentication Methods (`7:50`)

* 🟡 **Enterprise Wireless Authentication (`IEEE 802.1X` & `EAP`):**
  * **Three `802.1X` Roles:** **Supplicant** (client laptop/phone) → **Authenticator** (Wireless Access Point (`WAP`) or managed switch) → **Authentication Server** (`RADIUS` server connected to Active Directory (`AD`)).
  * **Extensible Authentication Protocol (`EAP`):** Framework carrying authentication methods over `802.1X`:
    * **`EAP-TLS` (Transport Layer Security):** **Most secure `EAP` method!** Requires digital certificates installed on **both** the authentication server **and every client device** (mutual authentication; harder to manage without Public Key Infrastructure (`PKI`)).
    * **`PEAP` (Protected Extensible Authentication Protocol):** Creates an encrypted `TLS` tunnel using a **server-side certificate only**, then passes standard username/password (`MS-CHAPv2`) safely inside that tunnel (very popular in enterprise Windows shops!).
    * **`EAP-TTLS` (Tunneled Transport Layer Security):** Similar to `PEAP` (server certificate tunnel), supporting broad legacy authentication protocols inside.
* 🟡 **Guest & Public Access Controls:**
  * **Captive Portal:** Redirects unauthenticated guest Wi-Fi users to a web login or Acceptable Use Policy (`AUP`) click-through page (hotels, airports, guest `VLANs`).
  * **Pre-Shared Key (`PSK`) Best Practices:** Use long random passphrases, separate Guest `SSIDs` onto an isolated `VLAN` with client isolation enabled, and never share the corporate `PSK` with visitors.

### 🛠️ Ticket `C2-014` — Lab (Objective 2.3): Wireless Encryption & Profile Security Audit (`HOST-7440`)

```powershell
netsh wlan show interfaces | Select-String "SSID|Radio type|Authentication|Cipher|Channel|Signal"
netsh wlan show profiles
```
