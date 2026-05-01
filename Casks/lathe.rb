cask "lathe" do
  arch arm: "darwin-arm64", intel: "darwin-x64"

  version "0.1.0-rc4"
  sha256 arm:   "bd09c1403cabb9f9dd23ef5f9b80b636bf6cbda309f568f487640fef141cfe6a",
         intel: "7ff35b2e90289c82a30401ab4bcd75d69256bac8193733a9e0a334ca3c8977d1"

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
  # the user's PATH gets a stable command name.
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

  uninstall delete: "#{HOMEBREW_PREFIX}/bin/lathe"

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
