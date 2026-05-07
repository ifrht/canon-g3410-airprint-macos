#!/usr/bin/env bash
set -euo pipefail

# Canon G3410 commonly advertises itself as "G3010 series" over IPP/AirPrint.
# This script configures a macOS CUPS queue using driverless printing.

PRINTER_IP="${1:-192.168.111.17}"
QUEUE_NAME="${2:-Canon_G3410}"
DISPLAY_NAME="${3:-Canon G3410 (AirPrint)}"
DEVICE_URI="ipp://${PRINTER_IP}/ipp/print"

echo "Configuring printer queue..."
echo "  IP        : ${PRINTER_IP}"
echo "  Queue     : ${QUEUE_NAME}"
echo "  URI       : ${DEVICE_URI}"

if ! command -v lpadmin >/dev/null 2>&1; then
  echo "Error: lpadmin not found. This script must run on macOS with CUPS tools."
  exit 1
fi

if ! command -v ipptool >/dev/null 2>&1; then
  echo "Error: ipptool not found. Install/enable CUPS command-line tools first."
  exit 1
fi

echo "Checking IPP endpoint..."
ipptool -tv "${DEVICE_URI}" /usr/share/cups/ipptool/get-printer-attributes.test >/dev/null

echo "Adding/updating queue with driverless model..."
sudo lpadmin \
  -p "${QUEUE_NAME}" \
  -E \
  -v "${DEVICE_URI}" \
  -m everywhere \
  -D "${DISPLAY_NAME}"

echo "Setting as default printer..."
lpoptions -d "${QUEUE_NAME}"

echo "Done. Current printer devices:"
lpstat -v

echo "Tip: test print with:"
echo "  lp -d ${QUEUE_NAME} /etc/hosts"
