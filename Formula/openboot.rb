class Openboot < Formula
  desc "Set up your macOS dev environment in one command"
  homepage "https://openboot.dev"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.1.0/openboot-darwin-arm64"
    sha256 "2d2453add3142f9b4274ff0026656843afff39919d1bbe010ad625c9c802c591"
  else
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.1.0/openboot-darwin-amd64"
    sha256 "fb67c3e6361f08929275acb584c8c99af5d9846a2d7a0b5bb2c921ed3a8fac94"
  end

  def install
    if Hardware::CPU.arm?
      bin.install "openboot-darwin-arm64" => "openboot"
    else
      bin.install "openboot-darwin-amd64" => "openboot"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openboot version")
  end
end
