#!/usr/bin/env bash
set -e

MCU="${1:-atmega162}"
case "$MCU" in
    atmega162|atmega2561) ;;
    *)
        echo "Usage: $0 [atmega162|atmega2561]"
        echo "  atmega162  - original x0xb0x CPU (default)"
        echo "  atmega2561 - x0xlarge"
        exit 1
        ;;
esac

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

make clean
make MCU="$MCU"

echo "Built $DIR/out/MarOS_${MCU}.hex"
