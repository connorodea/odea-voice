//! Private model storage for the macOS derivative. Configure before threads
//! start so discovery, downloads, and deletion all see the same private cache.

use std::path::{Path, PathBuf};

pub const BUNDLE_IDENTIFIER: &str = "com.connorodea.odeavoice";

fn model_home(home: &Path) -> PathBuf {
    home.join("Library")
        .join("Application Support")
        .join(BUNDLE_IDENTIFIER)
        .join("huggingface")
}

/// Called by the executable before Tauri, portable mode, or model workers.
pub fn configure_model_cache() -> Result<(), String> {
    let home = std::env::var_os("HOME")
        .filter(|value| !value.is_empty())
        .ok_or_else(|| "HOME is unavailable".to_string())?;
    let home = PathBuf::from(home);
    if !home.is_absolute() {
        return Err("HOME must be an absolute path".to_string());
    }
    let cache = model_home(&home);
    // Affect only this process. Never redirect the user's shell or use a
    // shared cache whose files another application may depend on.
    std::env::set_var("HF_HOME", &cache);
    std::env::set_var("HF_HUB_CACHE", cache.join("hub"));
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn model_cache_belongs_to_the_same_bundle_as_settings() {
        let config: serde_json::Value =
            serde_json::from_str(include_str!("../tauri.conf.json")).unwrap();
        assert_eq!(config["identifier"], BUNDLE_IDENTIFIER);
        assert_eq!(
            model_home(Path::new("/Users/example")),
            Path::new(
                "/Users/example/Library/Application Support/com.connorodea.odeavoice/huggingface"
            )
        );
    }

    #[test]
    fn bundle_does_not_grant_or_configure_upstream_updates() {
        let config: serde_json::Value =
            serde_json::from_str(include_str!("../tauri.conf.json")).unwrap();
        assert!(config["plugins"].get("updater").is_none());
        assert_eq!(config["bundle"]["createUpdaterArtifacts"], false);
        for raw in [
            include_str!("../capabilities/default.json"),
            include_str!("../capabilities/desktop.json"),
        ] {
            let capability: serde_json::Value = serde_json::from_str(raw).unwrap();
            assert!(!capability["permissions"]
                .as_array()
                .unwrap()
                .iter()
                .any(|permission| permission
                    .as_str()
                    .is_some_and(|p| p.starts_with("updater:"))));
        }
    }
}
