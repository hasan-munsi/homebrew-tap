cask "mechanical-keyboard-for-mac" do
  version "1.0.0"
  sha256 "53abaf53e081769f76ec93b2e90a4c223d28b5efd8e2adc16e436ebd8cf51bd0"

  url "https://github.com/hasan-munsi/mechanical-keyboard-for-mac/releases/download/v#{version}/MechanicalKeyboardForMac-#{version}.zip"
  name "Mechanical Keyboard For Mac"
  desc "Mechanical keyboard sounds for macOS, fully offline"
  homepage "https://github.com/hasan-munsi/mechanical-keyboard-for-mac"

  depends_on macos: ">= :ventura"

  app "Mechanical Keyboard For Mac.app"

  # The app is ad-hoc signed and not notarized (notarization needs a paid Developer ID),
  # so Gatekeeper refuses to open it while the download carries a quarantine flag.
  # Homebrew 7 removed the --no-quarantine option, so clear it here instead.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mechanical Keyboard For Mac.app"],
                   must_succeed: false
  end

  uninstall quit: "com.hasanmunsi.mechanicalkeyboardformac"

  zap trash: [
    "~/Library/Application Support/Mechanical Keyboard For Mac",
    "~/Library/Preferences/com.hasanmunsi.mechanicalkeyboardformac.plist",
    "~/Library/Saved Application State/com.hasanmunsi.mechanicalkeyboardformac.savedState",
  ]

  caveats <<~EOS
    Grant Accessibility access before the app can do anything:
    System Settings > Privacy & Security > Accessibility.
    That permission is what lets it detect keypresses in order to play a sound.
    It makes no network requests of any kind.

    This build is ad-hoc signed and not notarized, so its quarantine flag was
    cleared during install. Verify it yourself at any time with:

      codesign --verify --strict --verbose=2 "/Applications/Mechanical Keyboard For Mac.app"
  EOS
end
