#!/usr/bin/env bash
set -euo pipefail
echo "[attend] user install: begin: box"

export UENV_USR_OF="$HOME/.sys/of"
export RUSTUP_HOME="$UENV_USR_OF/rustup"
export CARGO_HOME="$UENV_USR_OF/cargo"
export PATH="$CARGO_HOME/bin:$PATH"

echo "[attend] install rust"
mapfile -t targets < /mnt/attend/fedora/list/rust/target.list
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
| sh -s -- -y --no-modify-path --default-toolchain none
rustup set profile complete
rustup toolchain install stable --force
rustup toolchain install nightly --force
rustup target add --toolchain stable "${targets[@]}"
rustup target add --toolchain nightly "${targets[@]}"
rustup default stable

echo "[attend] cargo install crates"
mapfile -t crates < /mnt/attend/fedora/list/rust/crate.list
for crate in "${crates[@]}"; do
    cargo install --locked "$crate"
done

echo "[attend] rust cleanup"
cargo cache --autoclean

echo "[attend] user install: done: box"
exit 0
