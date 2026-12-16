cask "gdw-mirror" do
  version "2.0.0"
  sha256 "ea235876f96b867f7abc84fdeac57f07c9c375eacbc7651d6a1643c2c2f3c716"

  url "https://github.com/josecruzchavez/gdw-mirror/releases/download/v#{version}/GDW-Mirror-#{version}-arm64.zip"

  name "GDW Mirror"
  desc "Share screens over a local network using NDI"
  homepage "https://mirror.gdw.mx/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "GDW Mirror.app"

  zap trash: [
    "~/Library/Application Support/com.gdw.mirror.host",
    "~/Library/Application Support/GDW Mirror",
    "~/Library/Application Support/mx.gdw.mirror",
    "~/Library/Caches/com.gdw.mirror.host",
    "~/Library/Caches/GDW Mirror",
    "~/Library/Caches/mx.gdw.mirror",
    "~/Library/Preferences/com.gdw.mirror.host.plist",
    "~/Library/Preferences/mx.gdw.mirror.plist",
    "~/Library/Saved Application State/com.gdw.mirror.host.savedState",
    "~/Library/Saved Application State/mx.gdw.mirror.savedState",
  ]

  caveats <<~EOS
    GDW Mirror runs from the menu bar without a Dock icon. Use its menu to
    share this screen or open the remote viewer. The first time you share,
    macOS will ask for Screen Recording permission.

    GDW Mirror 2.x uses NDI® and only supports Apple Silicon Macs with
    macOS 14 or later. The NDI runtime is bundled inside the app; you do not
    need to install NDI Runtime or NDI Tools separately.

    The macOS app is signed with Developer ID and notarized by Apple, so
    Gatekeeper should allow it to open without manually removing quarantine.
    The Windows app is available from Microsoft Store:
    https://apps.microsoft.com/store/detail/9N4WCWF6CR0B?cid=DevShareMCLPCS
  EOS
end
