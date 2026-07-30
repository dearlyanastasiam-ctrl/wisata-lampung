#!/bin/bash
set -e

git clone https://github.com/flutter/flutter.git --depth 1 --branch stable
export PATH="$PATH:$(pwd)/flutter/bin"

flutter doctor
flutter pub get
flutter build web --releasegit add vercel.json build.sh