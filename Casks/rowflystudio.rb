cask "rowflystudio" do
  version "1.2-2612061417"
  sha256 "dd12391a1f78a38db189877b65d234ab0794f4284e38f61c58172e66fa67930a"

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
