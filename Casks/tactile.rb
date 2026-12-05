cask "tactile" do
  version "1.0.0"
  sha256 "c12160ab63d3b0a1f397374ddb69801073398c516226df639bd7315a292da853"

  url "https://github.com/hasan-munsi/tactile/releases/download/v#{version}/Tactile-#{version}.zip"
  name "Tactile"
  desc "Mechanical keyboard sounds for macOS, fully offline"
  homepage "https://github.com/hasan-munsi/tactile"

  depends_on macos: ">= :ventura"

  app "Tactile.app"

  # The app is ad-hoc signed and not notarized (notarization needs a paid Developer ID),
  # so Gatekeeper refuses to open it while the download carries a quarantine flag.
  # Homebrew 7 removed the --no-quarantine option, so clear it here instead.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tactile.app"],
                   must_succeed: false
  end

  uninstall quit: "com.hasanmunsi.tactile"

  zap trash: [
    "~/Library/Application Support/Tactile",
    "~/Library/Preferences/com.hasanmunsi.tactile.plist",
    "~/Library/Saved Application State/com.hasanmunsi.tactile.savedState",
  ]

  caveats <<~EOS
    Grant Accessibility access before the app can do anything:
    System Settings > Privacy & Security > Accessibility.
    That permission is what lets it detect keypresses in order to play a sound.
    It makes no network requests of any kind.

    This build is ad-hoc signed and not notarized, so its quarantine flag was
    cleared during install. Verify it yourself at any time with:

      codesign --verify --strict --verbose=2 /Applications/Tactile.app
  EOS
end
