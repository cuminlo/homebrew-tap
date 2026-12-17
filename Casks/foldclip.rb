cask "foldclip" do
  version "0.1.1"
  sha256 "9d27d4230eb7d041e89f8f95fcce358cb9418d7312df1cdd0a289c8262f2c385"

  url "https://github.com/cuminlo/foldclip/releases/download/v#{version}/Foldclip-#{version}-arm64.zip"
  name "Foldclip"
  desc "Cross-platform clipboard & snippet manager built around Folder-as-Database"
  homepage "https://github.com/cuminlo/foldclip"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Foldclip.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Foldclip.app"]
  end

  uninstall quit: "com.foldclip.app"

  zap trash: [
    "~/Library/Caches/com.foldclip.app",
    "~/Library/Preferences/com.foldclip.app.plist",
  ]

  caveats <<~EOS
    Foldclip is self-signed and this cask clears com.apple.quarantine during installation.
    The signing certificate stays the same across releases, so the Accessibility grant survives upgrades.
    Upgrading from 0.1.0 (ad-hoc signed) needs the grant once more; macOS does not prompt, so turn Foldclip
    off and on again under System Settings -> Privacy & Security -> Accessibility, then relaunch Foldclip.
    Uninstalling or running --zap only removes the Local Cache and local preferences; your Sync Folder is never touched.
  EOS
end
