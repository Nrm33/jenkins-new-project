#!/bin/bash
APP_DIR="/var/www/nodeapp"

echo "Stopping old Node.js app..."
pkill -f "node index.js" || true

echo "Cleaning old files..."
rm -rf $APP_DIR/*

echo "Copying new files..."
cp -r /tmp/nodeapp/* $APP_DIR/

echo "Restarting Node.js..."
cd $APP_DIR
nohup node index.js > app.log 2>&1 &

echo "Done."
