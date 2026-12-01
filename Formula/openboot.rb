class Openboot < Formula
  desc "Set up your macOS dev environment in one command"
  homepage "https://openboot.dev"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.0.11/openboot-darwin-arm64"
    sha256 "bfda4917e8a579599835eb59514613a1f00ee1873be11ac19ad20372b6b995e7"
  else
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.0.11/openboot-darwin-amd64"
    sha256 "a7bd416eac0b05d40c3b97bc8e92b1f5d2948063de05c72d42c357de56b373b9"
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
