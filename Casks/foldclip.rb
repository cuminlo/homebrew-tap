cask "foldclip" do
  version "0.2.0"
  sha256 "01359a630c2c3464d05c6286fe15af54acaa16db3e70ce74288c14ab26dd2410"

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
