cask "uwdiff" do
  arch arm: "arm64", intel: "x64"

  version "3.1.2"
  sha256 arm:   "119bd849a78fdd181c680f07c5cf2ae6908f5f467ef6ff98f69785d830ce3e1a",
         intel: "df5535647e2cdb84331cdb328fde25bf0fd135144d81ce60d22c45207fe73379"

  url "https://github.com/amru195704/UwDiff/releases/download/v#{version}/UwDiff-#{version}-mac-#{arch}.dmg"
  name "UwDiff"
  desc "Compare two text, CSV or TSV files, or two folders, in any encoding, with the uvd command"
  homepage "https://github.com/amru195704/UwDiff"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "UwDiff.app"
  binary "#{appdir}/UwDiff.app/Contents/MacOS/uvd"
end
