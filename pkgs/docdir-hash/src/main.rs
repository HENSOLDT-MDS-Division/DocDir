#![cfg_attr(not(debug_assertions), deny(warnings))]
#![allow(non_snake_case)]

use sha2::Digest;
use std::io::Write;

fn hash(path: &str) -> Result<String, std::io::Error> {
    let file = std::fs::File::open(path)?;
    let mmap = unsafe { memmap::Mmap::map(&file)? };
    Ok(hex::encode(sha2::Sha256::digest(&mmap[..])))
}

fn main() {
    let matches = clap::App::new("docdir-hash")
        .arg(
            clap::Arg::new("sep")
                .default_value(" ")
                .long("sep")
                .takes_value(true),
        )
        .arg(clap::Arg::new("files").index(1).multiple(true))
        .get_matches();

    let sep = matches.value_of("sep").unwrap();
    let hashes: Vec<String> = matches
        .values_of("files")
        .unwrap()
        .map(|path| hash(path).unwrap())
        .collect();
    std::io::stdout()
        .lock()
        .write_all(hashes.join(sep).as_bytes())
        .unwrap();
}
