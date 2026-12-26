cask "unrung" do
  version "0.9.1"
  sha256 "2822397ab82c17829351073d43dc41bb9a33f39423d2849caa35cd40efe000be"

  url "https://github.com/flaviohbonfim/unrung-web/releases/download/v#{version}/UNRUNG-macos-arm64.zip"
  name "UNRUNG"
  desc "Procedural gothic pixel-art metroidvania"
  homepage "https://flaviohbonfim.github.io/unrung-web/"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "UNRUNG.app"

  caveats <<~EOS
    Enquanto o app nao for notarizado pela Apple, rode uma vez apos instalar:
      xattr -cr /Applications/UNRUNG.app
    (ou instale com: brew install --cask --no-quarantine flaviohbonfim/tap/unrung)
  EOS
end
