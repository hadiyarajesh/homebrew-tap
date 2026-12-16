cask "slate" do
  version "0.1.4"
  sha256 "d11e7d64342bc640dc221fb80b5fc7550ea284a73ca9596cc2e6d750ded66690"

  url "https://github.com/hadiyarajesh/slate/releases/download/v#{version}/Slate-#{version}.dmg"
  name "Slate"
  desc "Lightweight text editor"
  homepage "https://github.com/hadiyarajesh/slate"

  livecheck do
    url "https://github.com/hadiyarajesh/slate/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Slate.app"

  zap trash: [
    "~/Library/Application Scripts/com.hadiyarajesh.slate",
    "~/Library/Containers/com.hadiyarajesh.slate",
  ]
end
