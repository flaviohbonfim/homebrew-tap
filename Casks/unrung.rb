cask "unrung" do
  version "0.9.2"
  sha256 "290b63baaacda83a9fd8f6b6e377f44bebf21605e4738748ad007dc83395c2b9"

  url "https://github.com/flaviohbonfim/unrung-web/releases/download/v#{version}/UNRUNG-macos-arm64.zip"
  name "UNRUNG"
  desc "Procedural gothic pixel-art metroidvania"
  homepage "https://flaviohbonfim.github.io/unrung-web/"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "UNRUNG.app"

  caveats <<~EOS
    Enquanto o app nao for notarizado pela Apple, rode uma vez apos instalar:
      xattr -cr /Applications/UNRUNG.app
  EOS
end
