
#!/bin/bash

set -e

echo "=== Building Flutter Web ==="
flutter build web --release

echo "=== Sending files to Raspberry Pi ==="
rsync -az --delete build/web/ raspberrypi:~/web-build/

echo "=== Publishing on Raspberry Pi ==="
ssh -t raspberrypi "sudo rsync -a --delete ~/web-build/ /var/www/matches_app/"

echo "=== Deployment completed! ==="

