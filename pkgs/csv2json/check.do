exec>&2
test $(cargo -q run < check.csv) = $(<check.json)
cargo clippy --release
cargo fmt -- --check
