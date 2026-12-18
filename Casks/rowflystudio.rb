cask "rowflystudio" do
  version "1.6-2612181842"
  sha256 "d1031338c64d1e3b97d462971814f1634ed874c73a4a923d730bf2c81323b116"

  url "https://github.com/thomaswinkler/homebrew-rowflystudio/releases/download/studio-#{version}/RowflyStudio-#{version}.zip"
  name "RowflyStudio"
  desc "Editor for Rowfly scenic rowing routes, with the route command line tools"
  homepage "https://github.com/thomaswinkler/homebrew-rowflystudio"

  depends_on macos: :sequoia
  depends_on arch: :arm64
  depends_on formula: "osmium-tool"

  app "RowflyStudio.app"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-route"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-looks"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-region-data"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-bridge-clearance"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-bridge-spans"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-landmarks"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-waterway-line"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-doctor"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-boat-path"

  zap trash: [
    "~/Library/Caches/RowflyStudio",
    "~/Library/Preferences/com.twi.rowflystudio.plist",
  ]
end
