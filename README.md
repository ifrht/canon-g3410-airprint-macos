# Canon G3410 Driver for macOS (AirPrint/IPP) - Canon G3000 Series Setup Guide

[Türkçe](#türkçe) | [English](#english)

---

## Türkçe

### Genel Bakış

Bu proje, **Canon G3410** yazıcıyı macOS üzerinde resmi sürücü olmadan çalıştırmak için hazırlanmıştır.

Yaklaşım: Yazıcı IPP/AirPrint destekliyorsa, macOS tarafında `driverless` (CUPS `-m everywhere`) kurulum yapılır.

Bu sayfa özellikle şu aramalar için hazırlanmıştır: `canon g3410 macos driver`, `canon g3410 airprint`, `canon g3410 cups`, `canon g3410 ipp`.

### Kapsanan Modeller (Aynı Aile)

Bu kurulum en çok **Canon G3000/G3010 tabanlı ağ protokolü** kullanan modellerde işe yarar.

- Canon G3410
- Canon G3010
- Canon G3000 serisi (IPP/AirPrint yayınlayan varyantlar)

Not: Bölgeye göre model adı değişebilir. En doğru kontrol, yazıcının IPP kimliğinde `printer-make-and-model` alanına bakmaktır.

### Neden Bu Yöntem?

- Linux kaynakları (`cnijfilter2`) mevcut olsa da Linux/CUPS odaklıdır.
- macOS için sıfırdan sürücü port etmek zor ve bakım maliyeti yüksektir.
- IPP/AirPrint ile çoğu senaryoda stabil yazdırma sağlanır.

### Doğrulanan Teknik Bilgiler

- `<PRINTER_IP>:80` (HTTP): erişilebilir olmalı
- `<PRINTER_IP>:631` (IPP): erişilebilir olmalı
- `<PRINTER_IP>:9100` (Raw Socket): erişilebilir olmalı
- IPP kimliği: cihaz kendini `Canon G3010 series` olarak yayınlıyor
- IPP URI: `ipp://<PRINTER_IP>/ipp/print`

### Proje Yapısı

- `scripts/setup_g3410_macos.sh`: Otomatik kurulum scripti

### Gereksinimler

- macOS
- Yazıcı ile aynı ağ
- `lpadmin`, `lpoptions`, `lpstat`, `ipptool`
- `sudo` yetkisi

### Hızlı Kurulum

```bash
chmod +x scripts/setup_g3410_macos.sh
./scripts/setup_g3410_macos.sh <PRINTER_IP> Canon_G3410 "Canon G3410 (AirPrint)"
lp -d Canon_G3410 /etc/hosts
```

### Script Parametreleri

```bash
./scripts/setup_g3410_macos.sh <PRINTER_IP> <QUEUE_NAME> <DISPLAY_NAME>
```

- `PRINTER_IP` varsayılan: script içindeki varsayılan IP (isterseniz argümanla override edin)
- `QUEUE_NAME` varsayılan: `Canon_G3410`
- `DISPLAY_NAME` varsayılan: `Canon G3410 (AirPrint)`

### GUI ile Manuel Kurulum

1. `System Settings` -> `Printers & Scanners` -> `Add Printer`
2. `IP` sekmesi
3. Address: `<PRINTER_IP>`
4. Protocol: `Internet Printing Protocol (IPP)`
5. Queue: `/ipp/print`
6. Driver: `AirPrint` (veya `Secure AirPrint`)

### Sorun Giderme

- Yazıcı görünmüyorsa IP’yi ve aynı ağda olduğunuzu kontrol edin.
- IPP test komutu:

```bash
ipptool -tv ipp://<PRINTER_IP>/ipp/print /usr/share/cups/ipptool/get-printer-attributes.test
```

- Gerekirse raw fallback queue:

```bash
sudo lpadmin -p Canon_G3410_raw -E -v socket://<PRINTER_IP>:9100 -m everywhere
```

---

## English

### Overview

This project helps you use a **Canon G3410** on macOS without an official Canon macOS driver.

Approach: if the printer exposes IPP/AirPrint, install it as a `driverless` CUPS queue (`-m everywhere`).

This page is optimized for searches like: `canon g3410 macos driver`, `canon g3410 airprint`, `canon g3410 cups`, `canon g3410 ipp`.

### Supported Models (Same Family)

This setup is primarily intended for printers using the **Canon G3000/G3010 network protocol family**.

- Canon G3410
- Canon G3010
- Canon G3000 series variants that expose IPP/AirPrint

Note: model names can vary by region. The most reliable check is the IPP `printer-make-and-model` attribute.

### Why This Approach?

- The included Canon Linux sources (`cnijfilter2`) are Linux/CUPS-oriented.
- Porting a full vendor driver stack to macOS is high effort and hard to maintain.
- IPP/AirPrint usually provides stable day-to-day printing.

### Verified Technical Findings

- `<PRINTER_IP>:80` (HTTP): should be reachable
- `<PRINTER_IP>:631` (IPP): should be reachable
- `<PRINTER_IP>:9100` (Raw Socket): should be reachable
- IPP identity: printer advertises as `Canon G3010 series`
- IPP URI: `ipp://<PRINTER_IP>/ipp/print`

### Repository Structure

- `scripts/setup_g3410_macos.sh`: automated setup script

### Requirements

- macOS
- Same local network as the printer
- `lpadmin`, `lpoptions`, `lpstat`, `ipptool`
- `sudo` permissions

### Quick Start

```bash
chmod +x scripts/setup_g3410_macos.sh
./scripts/setup_g3410_macos.sh <PRINTER_IP> Canon_G3410 "Canon G3410 (AirPrint)"
lp -d Canon_G3410 /etc/hosts
```

### Script Arguments

```bash
./scripts/setup_g3410_macos.sh <PRINTER_IP> <QUEUE_NAME> <DISPLAY_NAME>
```

- `PRINTER_IP` default: script default IP (override with argument if needed)
- `QUEUE_NAME` default: `Canon_G3410`
- `DISPLAY_NAME` default: `Canon G3410 (AirPrint)`

### Manual GUI Setup

1. `System Settings` -> `Printers & Scanners` -> `Add Printer`
2. Open the `IP` tab
3. Address: `<PRINTER_IP>`
4. Protocol: `Internet Printing Protocol (IPP)`
5. Queue: `/ipp/print`
6. Driver/Use: `AirPrint` (or `Secure AirPrint`)

### Troubleshooting

- If printing fails, verify IP address and network reachability.
- Test IPP endpoint:

```bash
ipptool -tv ipp://<PRINTER_IP>/ipp/print /usr/share/cups/ipptool/get-printer-attributes.test
```

- Optional raw socket fallback queue:

```bash
sudo lpadmin -p Canon_G3410_raw -E -v socket://<PRINTER_IP>:9100 -m everywhere
```

---

Goal of this repository: provide a practical, maintainable macOS printing path for Canon G3410 and related G3000-family models.

- `canon-g3410`
- `canon-g3000`
- `canon-g3010`
- `macos-printer-driver`
- `airprint`
- `ipp`
- `cups`
- `printer-setup`
- `network-printer`
