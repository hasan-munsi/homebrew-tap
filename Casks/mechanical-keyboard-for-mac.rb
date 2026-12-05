cask "mechanical-keyboard-for-mac" do
  version "1.0.0"
  sha256 "53abaf53e081769f76ec93b2e90a4c223d28b5efd8e2adc16e436ebd8cf51bd0"

  url "https://github.com/hasan-munsi/mechanical-keyboard-for-mac/releases/download/v#{version}/MechanicalKeyboardForMac-#{version}.zip"
  name "Mechanical Keyboard For Mac"
  desc "Mechanical keyboard sounds for macOS, fully offline"
  homepage "https://github.com/hasan-munsi/mechanical-keyboard-for-mac"

  depends_on macos: ">= :ventura"

  app "Mechanical Keyboard For Mac.app"

  uninstall quit: "com.hasanmunsi.mechanicalkeyboardformac"

  zap trash: [
    "~/Library/Application Support/Mechanical Keyboard For Mac",
    "~/Library/Preferences/com.hasanmunsi.mechanicalkeyboardformac.plist",
    "~/Library/Saved Application State/com.hasanmunsi.mechanicalkeyboardformac.savedState",
  ]

  caveats <<~EOS
    This app is ad-hoc signed and is not notarized, so Gatekeeper will refuse to
    open it unless Homebrew skips quarantine. Install it with:

      brew install --cask --no-quarantine hasan-munsi/tap/mechanical-keyboard-for-mac

    After launching, grant Accessibility access in
    System Settings > Privacy & Security > Accessibility.
    That permission is what lets the app detect keypresses in order to play a sound.
    The app makes no network requests of any kind.
  EOS
end
