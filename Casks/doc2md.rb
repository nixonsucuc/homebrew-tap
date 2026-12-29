cask "doc2md" do
  version "1.0.0"
  sha256 "0ccc5ee26d135de3a5cd786a290b5af15fa7d665dd0b66b6ce3b948fb60c7337"

  url "https://github.com/nixonsucuc/doc2md/releases/download/v#{version}/doc2md-#{version}.dmg"
  name "doc2md"
  desc "Turn documents and scans into Markdown"
  homepage "https://github.com/nixonsucuc/doc2md"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "doc2md.app"

  zap trash: "~/.config/doc2md"

  caveats <<~EOS
    Apple has not notarised doc2md. The first time you open it, go to
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
