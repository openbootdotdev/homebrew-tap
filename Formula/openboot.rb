class Openboot < Formula
  desc "Set up your macOS dev environment in one command"
  homepage "https://openboot.dev"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.2.0/openboot-darwin-arm64"
    sha256 "b779cb3042d277887c819309585a30074cc44db2f020e0a7cd33508cec626f05"
  else
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.2.0/openboot-darwin-amd64"
    sha256 "dd18e82d4063e90d39645f3f247706512f5412c501896017f6b10dd60bea53ea"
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
