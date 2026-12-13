class Openboot < Formula
  desc "Set up your macOS dev environment in one command"
  homepage "https://openboot.dev"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.1.1/openboot-darwin-arm64"
    sha256 "98eacc61cee17d2e848379d5ecd618a832212f46d5b73437bbaa81483d163849"
  else
    url "https://github.com/openbootdotdev/openboot/releases/download/v1.1.1/openboot-darwin-amd64"
    sha256 "879914e1c49dbae41b65bc60fe41efac4dc049ffe4689b2ec8cb1ac006af41a8"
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
