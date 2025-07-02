#!/bin/bash
cargo init $@

sed s/0.1.0/1.0.0-devel/ Cargo.toml -i

sed -i '1s;^;#![warn(missing_docs, clippy::missing_docs_in_private_items)]\n\n;' src/*.rs

# Cargo auto generates one; we don't want that.
rm .gitignore
mv .gitignore.real .gitignore

rm init.sh
