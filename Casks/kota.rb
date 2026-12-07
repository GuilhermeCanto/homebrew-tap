cask "kota" do
  version "0.1.0"
  sha256 "4de8a16e07104f7860041e59ae20a06338328ac9ae5aa8357c4747e3afc0f3ac"

  url "https://github.com/GuilhermeCanto/kota/releases/download/v#{version}/Kota-#{version}.dmg"
  name "Kota"
  desc "Usage limits of your AI coding accounts, in the menu bar and a side dock"
  homepage "https://github.com/GuilhermeCanto/kota"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Kota.app"
  binary "#{appdir}/Kota.app/Contents/Helpers/kota"

  zap trash: [
    "~/.kota",
    "~/Library/Application Support/Kota",
    "~/Library/Caches/io.github.guilhermecanto.kota",
    "~/Library/HTTPStorages/io.github.guilhermecanto.kota",
    "~/Library/Preferences/io.github.guilhermecanto.kota.plist",
    "~/Library/Preferences/io.github.guilhermecanto.kota.telemetry.plist",
  ]

  caveats <<~EOS
    Kota is not notarized by Apple yet, so macOS blocks its first launch. Open Kota once, click
    Done, then open System Settings > Privacy & Security, click Open Anyway next to Kota, and
    confirm. You only do this once.
  EOS
end
