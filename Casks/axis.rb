# Axis source: d6ef62da53aa37f20e948dc4d7d147afeae81e0e
# Axis producer run: 32729153578
# Axis approval attestation: b8af12835392ed3921116b51ccc84892ed5c6efe48ce09f5b38655d450becb8a
cask "axis" do
  arch arm: "arm64"

  version "1.0.8"
  sha256 arm: "94bff12208395d2fe09b3713b766377bff96f7ef78291a7b61dcbbe7d5173a51"

  url "https://github.com/Jedward23/tryaxis.so/releases/download/macos-v#{version}/Axis-#{version}-macOS.dmg",
      verified: "github.com/Jedward23/tryaxis.so/"
  name "Axis"
  desc "Local-first workspace for coding agents"
  homepage "https://tryaxis.so/"

  depends_on arch: :arm64

  app "Axis.app"

  uninstall quit: "so.tryaxis.app.mac"

  # User projects and Axis state are intentionally preserved on uninstall.
  # Do not add a zap stanza without an explicit, separately reviewed data-loss policy.
end
