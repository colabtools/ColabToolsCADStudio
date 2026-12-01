//! Licence notices for ColabTools CAD Studio (GPL-3.0 §5(d) "Appropriate
//! Legal Notices" and §6 source offer).
//!
//! ColabTools CAD Studio is a modified version of Open CAD Studio
//! (github.com/HakanSeven12/OpenCADStudio). Every build links to the exact
//! source it was built from: the public fork at this build's commit.

use crate::app::Message;

/// The public repository that holds the source of every ColabTools build.
pub const SOURCE_REPO: &str = "https://github.com/colabtools/ColabToolsCADStudio";

/// The upstream project this is a modified version of.
pub const UPSTREAM_REPO: &str = "https://github.com/HakanSeven12/OpenCADStudio";

/// The source of this very build: the fork at the commit it was built from
/// (the whole tree, so the build scripts in `packaging/web/` are included).
pub fn source_url() -> String {
    let rev = env!("OCS_GIT_REV");
    let rev = rev.strip_suffix("-dirty").unwrap_or(rev);
    if rev.is_empty() || rev == "unknown" {
        SOURCE_REPO.to_string()
    } else {
        format!("{SOURCE_REPO}/tree/{rev}")
    }
}

/// A notice file served next to the web build (`LICENSE.txt`, `NOTICE.txt`,
/// `third-party-licenses.txt`), or the repository copy on native builds.
fn notice_url(file: &str, repo_path: &str) -> String {
    if cfg!(target_arch = "wasm32") {
        // Relative to the page, so it is the copy shipped with this build.
        file.to_string()
    } else {
        format!("{SOURCE_REPO}/blob/main/{repo_path}")
    }
}

pub fn license_url() -> String {
    notice_url("LICENSE.txt", "LICENSE")
}

pub fn notice_file_url() -> String {
    notice_url("NOTICE.txt", "NOTICE.md")
}

pub fn third_party_url() -> String {
    notice_url("third-party-licenses.txt", "web/third-party-licenses.txt")
}

/// Copyright line: upstream's authors, then ColabTools' changes.
pub const COPYRIGHT: &str = "Copyright © Hakan Seven and the Open CAD Studio contributors. \
     Modifications copyright © 2026 ColabTools.";

/// What the program is and the licence, with the no-warranty statement.
pub const LICENSE_NOTICE: &str = "ColabTools CAD Studio is a modified version of Open CAD Studio \
     (github.com/HakanSeven12/OpenCADStudio). It is free software: you can redistribute it and/or \
     modify it under the terms of the GNU General Public License, version 3. It comes with \
     ABSOLUTELY NO WARRANTY, to the extent permitted by law.";

/// The links a person needs: the licence, the source of this build, the
/// list of changes, and the third-party licences.
pub fn links() -> [(&'static str, Message); 4] {
    [
        ("Licence (GPL-3.0)", Message::OpenUrl(license_url())),
        ("Source code of this build", Message::OpenUrl(source_url())),
        ("Notices and changes", Message::OpenUrl(notice_file_url())),
        ("Third-party licences", Message::OpenUrl(third_party_url())),
    ]
}

#[cfg(test)]
mod tests {
    #[test]
    fn the_source_link_names_this_builds_commit() {
        let url = super::source_url();
        assert!(url.starts_with(super::SOURCE_REPO), "{url}");
        assert!(!url.ends_with("-dirty"), "{url}");
    }

    #[test]
    fn the_notice_says_no_warranty_and_names_the_licence() {
        assert!(super::LICENSE_NOTICE.contains("NO WARRANTY"));
        assert!(super::LICENSE_NOTICE.contains("GNU General Public License, version 3"));
        assert!(super::LICENSE_NOTICE.contains("Open CAD Studio"));
    }
}
