cask "foldclip" do
  version "0.3.0"
  sha256 "28e31549d9793b8036cdb01d7333ea1eb06e1d9ee43614907e579446e34dd141"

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
    Uninstalling or running --zap only removes the Local Cache and local preferences; your Sync Folder is never touched.
  EOS
end
