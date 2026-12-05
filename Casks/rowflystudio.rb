cask "rowflystudio" do
  version "1.0-2612051507"
  sha256 "1ff008f938b0a5917ac0504f64434aae1fc1c5cdc28fcaa37e9918e6298a4ffe"

  url "https://github.com/thomaswinkler/homebrew-rowflystudio/releases/download/studio-#{version}/RowflyStudio-#{version}.zip"
  name "RowflyStudio"
  desc "Editor for Rowfly scenic rowing routes, with the route command line tools"
  homepage "https://github.com/thomaswinkler/homebrew-rowflystudio"

  depends_on macos: ">= :sequoia"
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

  zap trash: [
    "~/Library/Caches/RowflyStudio",
    "~/Library/Preferences/com.twi.rowflystudio.plist",
  ]
end
