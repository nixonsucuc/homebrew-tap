cask "doc2md" do
  version "1.0.1"
  sha256 "19a211ec3568232e1b5d67f617d04170ed75dee185417a8ac1a662e6eea72a89"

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
