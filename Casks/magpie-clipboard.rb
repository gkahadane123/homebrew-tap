# This is made anew with every version of Magpie, so a change here wouldn't last.
#
# "magpie" alone is a different app in Homebrew, hence the longer name.
cask "magpie-clipboard" do
  version "1.0"
  sha256 "50c593e7027a9793254b6321fa709e247f0dbc533f2fc2fc23150920a5c50914"

  url "https://gkahadane123.github.io/magpie/Magpie-#{version}.dmg"
  name "Magpie"
  desc "Clipboard manager that lives in the notch"
  homepage "https://gkahadane123.github.io/magpie/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  # Apple has not checked Magpie, so macOS would stop it the first time and send you to
  # System Settings. It does that to everything with a download mark, which this takes off.
  # The checksum above still makes sure that you get the file that was put online.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Magpie.app"]
  end

  app "Magpie.app"

  uninstall quit: "com.ganesh.magpie"

  zap trash: [
    "~/Library/Application Support/Magpie",
    "~/Library/Preferences/com.ganesh.magpie.plist",
  ]

  caveats <<~EOS
    Open Magpie from Applications. From then on it is in the menu bar, and opens when the
    pointer reaches the notch, or with Command-Shift-V.

    Apple has not checked this app. It opens without a warning because the download mark
    was taken off it.
  EOS
end
