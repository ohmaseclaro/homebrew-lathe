cask "lathe" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.1.0-rc10"
  sha256 arm:   "442b7d6dc10c060ad504e32a6f59d8b010b19fca7c8d3848f50ee91504f973f9",
         intel: "fa2b9cb8a828f1e36bc19e3cc9db2d0fb5b37d53096d34e4fc3122cdb3409bd4"

  url "https://github.com/ohmaseclaro/lathe-cli/releases/download/v#{version}/lathe-#{arch}"
  name "lathe"
  desc "Terminal-first autonomous developer orchestration CLI"
  homepage "https://github.com/ohmaseclaro/lathe-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Brew copies the renamed file into HOMEBREW_PREFIX/bin via the binary stanza.
  # We rename lathe-darwin-arm64 / lathe-darwin-x64 to plain "lathe" so
  # the user's PATH gets a stable command name. Brew automatically removes the
  # symlink on uninstall — no explicit "uninstall delete:" stanza is needed
  # (and including one was causing brew to escalate to sudo on some setups,
  # breaking uninstall interactively).
  binary "lathe-#{arch}", target: "lathe"

  # Notarization tickets are looked up online by Gatekeeper; bare Mach-O
  # binaries can't be stapled. Strip quarantine defensively so first launch
  # doesn't show a "downloaded from the internet" prompt — the notarization
  # check still happens, this just suppresses the pre-check dialog.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-d", "com.apple.quarantine", "#{staged_path}/lathe-#{arch}"],
                   sudo: false,
                   must_succeed: false
  end

  # zap removes per-user state. Conservative defaults — we don't trash the
  # macOS Application Support dir without an explicit zap; users may still
  # want their configured keys around.
  zap trash: [
    "~/Library/Application Support/lathe",
    "~/Library/Caches/lathe",
    "~/.local/share/lathe",
    "~/.cache/lathe",
  ]

  caveats <<~CAVEATS
    Run `lathe setup` once after install to:
      • Set your Cursor + OpenAI API keys (`crsr_…` and `sk-…`)
      • Install graphify (Python knowledge-graph builder; Tier 1 codebase awareness)

    Auto-update is enabled by default. Disable with:
      DISABLE_AUTOUPDATER=1   # background check off (still applies staged updates)
      DISABLE_UPDATES=1       # all update mechanics off

    Diagnose problems:
      lathe doctor
  CAVEATS
end
