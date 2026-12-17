cask "foldclip" do
  version "0.1.0"
  sha256 "ff93d04a4f6389dd4625ac9e41ce544a3b188cabc84cb6073b606ea26c743e91"

  url "https://github.com/cuminlo/foldclip/releases/download/v#{version}/Foldclip-#{version}-arm64.zip"
  name "Foldclip"
  desc "Cross-platform clipboard & snippet manager built around Folder-as-Database"
  homepage "https://github.com/cuminlo/foldclip"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Foldclip.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Foldclip.app"]
  end

  uninstall quit: "com.foldclip.app"

  zap trash: [
    "~/Library/Caches/com.foldclip.app",
    "~/Library/Preferences/com.foldclip.app.plist",
  ]

  caveats <<~EOS
    Foldclip is currently ad-hoc signed and this cask clears com.apple.quarantine during installation.
    After upgrading, if auto-paste or cursor positioning stops working, re-enable Foldclip under:
      System Settings -> Privacy & Security -> Accessibility
    Uninstalling or running --zap only removes the Local Cache and local preferences; your Sync Folder is never touched.
  EOS
end
