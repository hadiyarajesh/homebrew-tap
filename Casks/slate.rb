cask "slate" do
  version "0.1.5"
  sha256 "7ba527a8be14f25446ab8f9ecee9bdbc14998eb1ee264384faff394f28bfd3ff"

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
