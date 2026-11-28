fn main() {
    println!("cargo:rerun-if-changed=assets/branding/SafeUSB-Eject.ico");
    println!("cargo:rerun-if-changed=app.rc");
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() != Ok("windows") { return; }
    let out = std::path::PathBuf::from(std::env::var_os("OUT_DIR").unwrap()).join("safeusb.res");
    let rc = std::env::var_os("SAFEUSB_RC").unwrap_or_else(|| "rc.exe".into());
    let status = std::process::Command::new(rc).arg("/nologo").arg("/fo").arg(&out).arg("app.rc").status().expect("Windows SDK resource compiler rc.exe required; use build.ps1");
    assert!(status.success(), "Icon resource compilation failed");
    println!("cargo:rustc-link-arg-bin=safe-usb-eject={}", out.display());
}
