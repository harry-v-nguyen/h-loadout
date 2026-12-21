#!/usr/bin/env bash

set -e

echo -e "Configuring fresh install...\n"

./scripts/ubuntu-24.04/install-all.sh
./scripts/ubuntu-24.04/setup-all.sh

echo "Finished configuring fresh install..."
