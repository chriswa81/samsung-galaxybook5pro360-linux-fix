# Samsung Galaxy Book 5 Pro 360 — Linux Sensor & Tablet Mode Fix

✅ **Automatic tablet mode and sensor support for Linux (Mint, Ubuntu, Fedora etc.) on the Galaxy Book 5 Pro 360 (Intel Lunar Lake).**

---

## 🧩 Background

By default, Linux detects the Intel Integrated Sensor Hub (ISH) on this device but fails to load its firmware:
```
intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
```
As a result, tablet mode, accelerometer, and light sensors don't work.

This guide shows how to extract the correct **ISH firmware** from Windows and enable full automatic tablet mode on Linux.

---

## 🪄 Working features after this fix

| Feature | Status | Notes |
|----------|---------|-------|
| Automatic tablet mode (keyboard/touchpad disabled when flipped) | ✅ | Works perfectly |
| Accelerometer & screen orientation | ✅ | Detected by `iio-sensor-proxy` |
| Ambient light sensor | ✅ | Adjusts brightness dynamically |
| Audio output | 🚧 | Still under development (related to ALC298 amp init) |

---

## ⚙️ Steps

### 1️⃣ Locate the firmware under Windows

In your Windows partition, navigate to:
```
C:\Windows\System32\DriverStore\FileRepository\
```
Search for a folder similar to:
```
ishheciextensiontemplate.inf_amd64_<randomstring>\
FwImage\0003\
```

Inside, you'll find a `.bin` file such as:
```
ish_lnlm_053dca6a.bin
or
ishS_SI_5.8.0.7728.bin
```

Copy this file to a USB stick.

---

### 2️⃣ Install the firmware under Linux

In Linux, copy the file to the correct directory:

```bash
sudo mkdir -p /lib/firmware/intel/ish
sudo cp ~/Downloads/ishS_SI_5.8.0.7728.bin /lib/firmware/intel/ish/ish_lnlm.bin
sudo update-initramfs -u
sudo reboot
```

---

### 3️⃣ Verify after reboot

Check that the firmware loads correctly:

```bash
dmesg | grep ish
```

Expected result:
```
intel_ish_ipc ... firmware loaded successfully
```

Then:
```bash
ls /sys/bus/iio/devices/
monitor-sensor
```

You should now see multiple `iio:deviceX` entries and live sensor updates!

---

## 🧠 Technical Details

- The **Intel ISH** is a small microcontroller that handles motion, hinge angle, and light sensors.
- Linux ships a *generic* firmware (`ish_lnlm.bin.zst`) that doesn’t work on new Lunar Lake devices.
- The correct binary from Windows enables these sensors immediately.
- Once the firmware loads, `iio-sensor-proxy` will automatically detect and manage tablet mode.

---

## 🧩 Credits

- Original discovery by **@melvyn2** and contributors on  
  [joshuagrisham/samsung-galaxybook-extras#57](https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/57)
- This repo adapts and confirms the solution for the  
  **Samsung Galaxy Book 5 Pro 360 (Lunar Lake)** under **Linux Mint / Ubuntu**.

---

## ⚖️ License

This documentation is released under the [MIT License](LICENSE).

> **Note:** Do not redistribute the firmware file itself.  
> It is proprietary Intel software extracted from your own licensed Windows installation.

---

## 🧰 Optional: Quick Status Check Script

Included in `scripts/check_ish_status.sh`:

```bash
#!/bin/bash
echo "=== Checking Intel ISH status ==="
dmesg | grep ish | tail -n 10
ls /sys/bus/iio/devices/ 2>/dev/null || echo "No IIO devices found."
```
---

💚 Enjoy full tablet mode on Linux with your Galaxy Book 5 Pro 360!
