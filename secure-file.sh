#!/bin/bash
set -e

DIR="$HOME/devops-secure"

mkdir -p "$DIR"
touch "$DIR/file1" "$DIR/file2" "$DIR/file3"
chmod 600 "$DIR/file1" "$DIR/file2" "$DIR/file3"

echo "Secure setup complete"
