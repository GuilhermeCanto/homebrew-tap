cask "kota" do
  version "0.1.0"
  sha256 "a4de9ad0d813dc566b193129ebd4f37d60c9871c3c78839377ef428eff6a57a4"

  url "https://github.com/GuilhermeCanto/kota/releases/download/v#{version}/Kota-#{version}.dmg"
  name "Kota"
  desc "Usage limits of your AI coding accounts, in the menu bar and a side dock"
  homepage "https://github.com/GuilhermeCanto/kota"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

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
    Kota is not signed with an Apple Developer ID yet, so macOS asks before its first launch.
    Right-click Kota in Applications, choose Open, then Open again. If macOS still refuses, open
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
