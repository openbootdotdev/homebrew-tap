class Openboot < Formula
  desc "Set up your macOS dev environment in one command"
  homepage "https://openboot.dev"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.1.3/openboot-darwin-arm64"
    sha256 "2582062ca8f6ca2299d86e64be9fec83a6af4e71c1e1403b2f5294033773f8d1"
  else
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.1.3/openboot-darwin-amd64"
    sha256 "01d23818007c1eb29f8159f84f6e38a87c24ae40c68d632c32919ddc5311154f"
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
