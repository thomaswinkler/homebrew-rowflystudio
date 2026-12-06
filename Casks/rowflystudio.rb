cask "rowflystudio" do
  version "1.1-2612061049"
  sha256 "bd3d30af0a25cf8681736dd4e7c12efb64e990b1eddf7f96374e70d92853df32"

  url "https://github.com/thomaswinkler/homebrew-rowflystudio/releases/download/studio-#{version}/RowflyStudio-#{version}.zip"
  name "RowflyStudio"
  desc "Editor for Rowfly scenic rowing routes, with the route command line tools"
  homepage "https://github.com/thomaswinkler/homebrew-rowflystudio"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "RowflyStudio.app"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-route"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-looks"
  binary "#{appdir}/RowflyStudio.app/Contents/Resources/bin/rowfly-prefill"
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
