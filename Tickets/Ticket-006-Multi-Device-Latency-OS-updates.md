# 🎫 Ticket #006 — Multi-Device Web & AI Latency Triage
* **Support Tier:** 🟢 [Tier 1]
* **Category:** 🌐 Network / 🖥️ OS
* **Status:** ✅ Closed
* **Affected Devices:** Dell Latitude 7440 (`HOST-7440`), Apple iPad, Apple iPhone

## 1. Symptoms Reported
* Sluggish page loads and delayed AI chat responses across multiple devices on the home Wi-Fi network.

## 2. Diagnostic & Root Cause Analysis
* **Windows 11 (`HOST-7440`):** Verified OS build (`Windows 11 Pro 10.0.26300`) and ran ICMP latency checks (`ping`) to isolate local Wi-Fi jitter vs. ISP WAN congestion.
* **Apple iPad:** Discovered background iPadOS system update and concurrent Udemy offline video downloads saturating downstream bandwidth.
* **Apple iPhone:** Identified Wi-Fi **Low Data Mode** enabled on the active SSID, throttling background network synchronization and pre-fetching.

## 3. Remediation Steps
1. Paused background iPadOS download and staggered Udemy course downloads until off-peak study hours.
2. Disabled **Low Data Mode** under **Settings > Wi-Fi > (i)** on iPhone.
3. Flushed DNS cache (`ipconfig /flushdns`) and verified clean round-trip latency on `HOST-7440`.

## 4. Verification & Outcome
* Web browsing and AI response times returned to normal across all three devices.
