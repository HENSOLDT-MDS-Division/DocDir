#![cfg_attr(not(debug_assertions), deny(warnings))]

fn main() {
    let json: Result<serde_json::Value, _> = csv::ReaderBuilder::new()
        .has_headers(false)
        .from_reader(std::io::stdin())
        .records()
        .map(|result| {
            result.map(|record| {
                let json: serde_json::Value = record.iter().map(|v| serde_json::json!(v)).collect();
                json
            })
        })
        .collect();
    match json {
        Err(e) => {
            eprintln!("{}", e);
            std::process::exit(1);
        }
        Ok(v) => {
            print!("{}", v);
        }
    }
}
