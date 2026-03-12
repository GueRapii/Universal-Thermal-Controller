# Universal Thermal Controller (UTC)

![Android](https://img.shields.io/badge/Platform-Android-green?style=flat-square&logo=android)
![KernelSU](https://img.shields.io/badge/Compatibility-KernelSU%20%2F%20Magisk-blue?style=flat-square)
![License](https://img.shields.io/badge/License-GPL--3.0-orange?style=flat-square)

A Magisk/KernelSU Module designed to act as a **Universal Disable Thermal** solution. It allows you to bypass system throttling and provides granular control over hardware thermal engines via a real-time web dashboard.

---

## 🌟 Key Features

This module serves a lightweight web interface to manage low-level thermal configurations:

*   **📊 Web Dashboard:**
    *   Intuitive UI served locally via BusyBox `httpd` at `http://localhost:8080`.
    *   Low-latency control using Shell-CGI architecture.
*   **⚙️ Engine & Core Management:**
    *   **Thermal Engine:** Stop/Start Qualcomm or Vendor-specific services.
    *   **Core Control:** Toggle kernel-level CPU core throttling.
    *   **BCL & VDD:** Manage Battery Current Limits and Voltage restrictions.
*   **🌡️ Thermal Zone Control:**
    *   Manually Enable/Disable specific hardware thermal monitoring zones.
    *   Dynamic performance switching (ON = Disable Throttling).
*   **📡 Live Telemetry & Monitoring:**
    *   Grid-view sensor monitoring with millidegree precision.
    *   **Smart Notifications:** Background monitoring service for disabled sensors [Experimental].

## ⚠️ Requirements

*   **OS:** Android 9.0 (Pie) up to Android 16.
*   **Root:** Magisk, KernelSU, or APatch installed.
*   **Environment:** BusyBox (detected automatically via `/data/adb`).

## 📥 Installation

1.  Download the module zip.
2.  Install via Magisk App / KernelSU Manager.
3.  Reboot your device.
4.  **Access:** Click the **Action** button in your manager app or visit `http://localhost:8080`.

## 💬 Support & Community

Join our Telegram channel for updates or contact the developers directly:

[![Telegram Channel](https://img.shields.io/badge/Telegram-Channel-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/randommodules)
[![GueRapii](https://img.shields.io/badge/Chat-GueRapii-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/GueRapii)

## ⚠️ Disclaimer

**Hardware Damage Risk.** Disabling thermal protection can lead to permanent hardware damage or battery degradation. This module is intended for advanced users who understand the risks of running hardware outside of OEM thermal limits. Use at your own risk.

## 🛠️ Uninstallation

Simply remove the module via your root manager and reboot. System services and `sysfs` nodes will revert to their default kernel behavior upon the next boot.

## 📜 License

---
Copyright © 2026 GueRapii (@randommodules).
This module is free to use. However, **copying, redistributing, or using this code in other scripts requires explicit permission** from the developer and must include proper attribution.
