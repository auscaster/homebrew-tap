class Scafld < Formula
  desc "Deterministic protocol for multi-phase agent work"
  homepage "https://auscaster.com/scafld"
  version "2.5.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.16/scafld_2.5.16_darwin_arm64"
      sha256 "689c6304787aaaff47e415e5965a4bf7d5445311c8d5ccee9304453e0d431da1"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.16/scafld_2.5.16_darwin_amd64"
      sha256 "53e35f7711107adb6478e21f931b66c5b5415902d62f844dbf7253c6c9db3728"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.16/scafld_2.5.16_linux_arm64"
      sha256 "3e15242d318b819539b2f3f16e1922b6e892f47bd844c9dff5f13bd2c37cb368"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.16/scafld_2.5.16_linux_amd64"
      sha256 "58c5602b4dd0a2ae7573c26c6e4d3348941ec215d5eb7e14d1cef57c3c30f76f"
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
