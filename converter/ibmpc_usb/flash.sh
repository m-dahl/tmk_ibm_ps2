PORT=/dev/cu.usbmodem*
TIMEOUT=10

echo "Waiting for serial port..."
for i in {1..100}; do
  if ls $PORT >/dev/null 2>&1; then
    echo "Port found"
    break
  fi
  sleep 0.1
done

/Users/martin/Library/Arduino15/packages/arduino/tools/avrdude/8.0.0-arduino1/bin/avrdude -C /Users/martin/Library/Arduino15/packages/arduino/tools/avrdude/8.0.0-arduino1/etc/avrdude.conf -v -V -patmega32u4 -cavr109 -P $PORT -b57600 -D -Uflash:w:/Users/martin//sw/tmk_keyboard/converter/ibmpc_usb/ibmpc_usb_atmega32u4.hex:i
