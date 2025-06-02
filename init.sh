#!/bin/bash
cargo init $@

sed s/0.1.0/1.0.0-devel/ Cargo.toml -i

# Cargo auto generates one; we don't want that.
rm .gitignore
mv .gitignore.real .gitignore

rm init.sh
