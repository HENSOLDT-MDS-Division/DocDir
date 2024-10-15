use assert_cmd::prelude::*; // Add methods on commands

#[test]
fn normal() {
    std::process::Command::new("sh")
        .arg("check.do")
        .assert()
        .success();
}
