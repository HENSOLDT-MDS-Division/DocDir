#![cfg_attr(not(debug_assertions), deny(warnings))]

extern crate base64;
use anyhow::Context;
use std::{error, fmt, fs, io, os, process, str};

#[derive(Debug)]
struct InputError {
    value: serde_json::value::Value,
}
impl error::Error for InputError {}
impl fmt::Display for InputError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "InputError for {}", self.value)
    }
}

fn create(v: &serde_json::value::Value, path: &str) -> anyhow::Result<()> {
    match v {
        serde_json::value::Value::String(s) => {
            const SYM_ID: &str = "SYM ";
            if let Some(sym) = s.strip_prefix(SYM_ID) {
                let decoded = base64::decode(&sym)?;
                os::unix::fs::symlink(str::from_utf8(&decoded)?, path)?;
            } else {
                fs::write(path, base64::decode(&s)?)?;
            }
        }
        serde_json::value::Value::Object(o) => {
            match fs::create_dir(path) {
                Ok(_) => {}
                Err(e) => {
                    if e.kind() != io::ErrorKind::AlreadyExists {
                        return Err(e.into());
                    }
                }
            };
            o.iter().try_for_each(|(key, value)| {
                if key.contains('/') {
                    return Err(anyhow::anyhow!("No '/' allowed in filename: {}", key));
                }
                let child_path = String::from(path) + "/" + key;
                create(value, &child_path).with_context(|| {
                    format!("Failed to create path + file: '{}' + '{}'", path, key)
                })
            })?;
        }
        serde_json::value::Value::Null => {}
        _ => return Err((InputError { value: v.clone() }).into()),
    };
    Ok(())
}

fn main() {
    process::exit(match serde_json::from_reader(io::stdin()) {
        Ok(v) => match create(&v, ".") {
            Ok(_) => 0,
            Err(e) => {
                eprintln!("{:?}", e);
                2
            }
        },
        Err(e) => {
            eprintln!("{:?}", e);
            1
        }
    })
}
