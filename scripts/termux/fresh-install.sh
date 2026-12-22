#!/usr/bin/env bash

set -e

echo -e "Configuring fresh install...\n"

bash ./scripts/termux/install-all.sh
bash ./scripts/termux/setup-all.sh

echo "Finished configuring fresh install..."
