cask "golinks" do
  version "2.0.0"

  on_arm do
    url "https://github.com/nandyne/golinks/releases/download/v2.0.0/golinks-darwin-arm64"
    sha256 "0026842c3418e98ca50f0c78c053b32ec576b559845a8d83665334795f1af6a8"
  end
  on_intel do
    url "https://github.com/nandyne/golinks/releases/download/v2.0.0/golinks-darwin-amd64"
    sha256 "b2d9c64bc44ce389b6a899dc3d5abb0120b884c4467e5367155322a5cc958f07"
  end

  name "GoLinks"
  desc "Self-hosted go/ link shortener"
  homepage "https://github.com/nandyne/golinks"

  binary "golinks-darwin-arm64", target: "golinks" if Hardware::CPU.arm?
  binary "golinks-darwin-amd64", target: "golinks" if Hardware::CPU.intel?

  postflight do
    system "xattr", "-dr", "com.apple.quarantine", "#{staged_path}/golinks-darwin-#{Hardware::CPU.arm? ? "arm64" : "amd64"}"
  end

  zap trash: [
    "~/Library/Application Support/golinks",
    "~/.golinks",
  ]
end
