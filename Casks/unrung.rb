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

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/UNRUNG.app"]
  end

  caveats <<~EOS
    Se o macOS ainda exibir aviso de segurança na primeira abertura, rode:
      xattr -cr /Applications/UNRUNG.app
  EOS
end
