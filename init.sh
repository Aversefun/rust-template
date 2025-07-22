#!/bin/bash
set -e

cargo init $@

sed -i '1s;^;//! New Rust Project\n#![warn(missing_docs, clippy::missing_docs_in_private_items)]\n\n;' src/*.rs

# Cargo auto generates one; we don't want that.
rm .gitignore
mv .gitignore.real .gitignore

rm -rf .git

rm init.sh
