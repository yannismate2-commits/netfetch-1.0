# 🌐 NetFetch

**A lightweight terminal network information tool for Linux, inspired by Fastfetch.**

NetFetch displays useful network information directly in your terminal, using a clean ASCII interface and colored output.

## ✨ Features

- **Network Interface:** Displays the active network interface.
- **Wi-Fi Information:** SSID and connection frequency.
- **IP Addresses:** Private and public IPv4 and IPv6.
- **Ping:** Measures IPv4 and IPv6 latency.
- **Packet Loss:** Displays packet loss percentage.
- **Signal Strength:** Wi-Fi signal indicator from 0 to 5 bars.
- **Frequency Detection:** Identifies 2.4 GHz, 5 GHz and 6 GHz connections.

## 📸 Preview

```text
       _   _      _   _____     _       _
      | \ | | ___| |_|  ___|__ | |_ ___| |__
      |  \| |/ _ \ __| |_ / _ \| __/ __| '_ \
      | |\  |  __/ |_|  _| (_) | || (__| | | |
      |_| \_|\___|\__|_|  \___/ \__\___|_| |_|

       Network        STARLINK
       Interface      wlx503eaaaf5e0a
       IPv4           192.168.x.x
       Public IPv4    ...
       Ping IPv4      ... ms
       Packet Loss    ...%
       Signal         ■■□□□ 2/5
       Frequency      2.4 GHz
```

## 📦 Requirements

- Linux
- Bash
- iproute2
- curl
- iw
- iputils-ping

## 🚀 Installation

Clone the repository:

```bash
git clone https://github.com/yannismate2-commits/netfetch-1.0.git
cd netfetch-1.0
```

Install dependencies on Debian/Ubuntu-based distributions:

```bash
sudo apt install curl iw iproute2 iputils-ping
```

Make the script executable:

```bash
chmod +x netfetch.sh
```

Run NetFetch:

```bash
./netfetch.sh
```

## ⚙️ How It Works

NetFetch uses standard Linux networking utilities to retrieve network information.

Public IP addresses are retrieved through ipify. Ping measurements use ICMP packets, while Wi-Fi information is obtained through `iw`.

## ⚠️ Notes

- Public IP detection requires an internet connection.
- IPv6 information may be unavailable if your network does not support IPv6.
- Wi-Fi signal strength is not applicable to Ethernet connections.
- Signal strength is an approximate indicator, not a direct measurement of internet speed.

## 📄 License

This project is open-source. A license has not yet been specified.

---

**Developed by [yannismate2-commits](https://github.com/yannismate2-commits).**
