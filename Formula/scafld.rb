class Scafld < Formula
  desc "Deterministic protocol for multi-phase agent work"
  homepage "https://auscaster.com/scafld"
  version "2.5.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.13/scafld_2.5.13_darwin_arm64"
      sha256 "2de7814d5cd49e0d39dbb3db5e54890f1d294cb8f3e590e8d367979c58936009"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.13/scafld_2.5.13_darwin_amd64"
      sha256 "87f6c08eba8093d7901ea4ec70d492e7f899f3b8ef6c0f2adad44ffe8995b662"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.13/scafld_2.5.13_linux_arm64"
      sha256 "d76d9bc9306b74b64f25da880bcb4da64b547ec27a928bbd37a56799f73d7239"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.13/scafld_2.5.13_linux_amd64"
      sha256 "b75704659022936f20f40120db7b07f8b92bbdac627fa8113c17aef6c2616d99"
    end
  end

  def install
    bin.install Dir["scafld_*"].first => "scafld"
    chmod 0755, bin/"scafld"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scafld --version")
  end
end
