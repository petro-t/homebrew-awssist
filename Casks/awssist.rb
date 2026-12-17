cask "awssist" do
  version "0.3.1"
  sha256 "be1dc8cc608a9c2de87e6512d993d14c47f5b429bdd31696bc67e119de1e3553"

  url "https://github.com/petro-t/awssist/releases/download/v#{version}/AWSsist-#{version}-arm64.dmg"
  name "AWSsist"
  desc "Desktop AWS profile and session manager"
  homepage "https://github.com/petro-t/awssist"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "AWSsist.app"

  # AWSsist is not yet code-signed/notarized. Without this, macOS Gatekeeper
  # would refuse to launch the freshly-copied app with a "damaged" message.
  # Stripping the quarantine xattr that Homebrew applies to the downloaded DMG
  # lets the user open the app normally on first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/AWSsist.app"]
  end

  uninstall quit: "com.awssist.app"

  zap trash: [
    "~/Library/Application Support/awssist",
    "~/Library/Logs/AWSsist",
    "~/Library/Preferences/com.awssist.app.plist",
    "~/Library/Saved Application State/com.awssist.app.savedState",
  ]
end
