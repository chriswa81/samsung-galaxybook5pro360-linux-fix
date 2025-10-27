#!/bin/bash
echo "=== Checking Intel ISH status ==="
dmesg | grep ish | tail -n 10
echo ""
echo "=== Checking IIO sensor devices ==="
if [ -d /sys/bus/iio/devices/ ]; then
    ls /sys/bus/iio/devices/
else
    echo "No IIO devices found."
fi
