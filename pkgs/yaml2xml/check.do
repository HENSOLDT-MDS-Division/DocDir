exec>&2
cargo clippy --release
cargo fmt -- --check
