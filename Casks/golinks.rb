cask "golinks" do
  version "2.1.0"

  on_arm do
    url "https://github.com/nandyne/golinks/releases/download/v2.1.0/golinks-darwin-arm64"
    sha256 "dfa784bdc7f3609cf97892aa0cc6ad82cc677d3686a85b1287ce9c4ae657c6a8"
    binary "golinks-darwin-arm64", target: "golinks"
  end
  on_intel do
    url "https://github.com/nandyne/golinks/releases/download/v2.1.0/golinks-darwin-amd64"
    sha256 "6356b591d9229c79f81cc9ce46906469445724356d0d7f394d5486692b3bfbf6"
    binary "golinks-darwin-amd64", target: "golinks"
  end

  name "GoLinks"
  desc "Self-hosted go/ link shortener"
  homepage "https://github.com/nandyne/golinks"

  postflight do
    system "/usr/bin/xattr", "-dr", "com.apple.quarantine", "#{staged_path}/golinks-darwin-#{Hardware::CPU.arm? ? "arm64" : "amd64"}"
  end

  zap trash: [
    "~/Library/Application Support/golinks",
    "~/.golinks",
  ]
end
