class Scafld < Formula
  desc "Deterministic protocol for multi-phase agent work"
  homepage "https://auscaster.com/scafld"
  version "2.5.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.12/scafld_2.5.12_darwin_arm64"
      sha256 "491b9c680192e01006406503410f8e5fbf48c2499edc8dd6067b6abbf8f93079"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.12/scafld_2.5.12_darwin_amd64"
      sha256 "08467663fea17e84a6aa69a1238a0465c9754389a191b49867d7d2f2cd22ef47"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.12/scafld_2.5.12_linux_arm64"
      sha256 "9c658dbcc0d1409dc6c461ece54ba6b3108b0c44eda689270816aec8d0465f89"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.12/scafld_2.5.12_linux_amd64"
      sha256 "10f46173a018c89e4b53bbadc7188156e5d35adbb77cf0d115814e7bde514fb6"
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
