cask "axis" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 arm: "06cb7f317f7587dc83acceb27f3025c928867cc4e876f42bd260957d6fac06b6"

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
