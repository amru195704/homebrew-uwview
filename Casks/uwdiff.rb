cask "uwdiff" do
  arch arm: "arm64", intel: "x64"

  version "2.0.3"
  sha256 arm:   "8aab191c8c357b7c8dcd14664fd562630dc306dd4267868e324db46336280b20",
         intel: "4834f641a1145e2863e62ec9bdacfec3c9e410542d6410dc626b694afe9a09e0"

  url "https://github.com/amru195704/UwDiff/releases/download/v#{version}/UwDiff-#{version}-mac-#{arch}.dmg"
  name "UwDiff"
  desc "Compare two files or folders in any format or encoding, with the uvd command"
  homepage "https://github.com/amru195704/UwDiff"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "UwDiff.app"
  binary "#{appdir}/UwDiff.app/Contents/MacOS/uvd"
end
