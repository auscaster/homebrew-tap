class Ugt < Formula
  desc "Get open-source GitHub projects running on your computer, with your AI app"
  homepage "https://usegeekthing.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/usegeekthing/ugt/releases/download/v0.3.4/ugt-darwin-arm64"
      sha256 "289d1010d47113a1dc1f8b5c1f65e145532bae26fa451191cfeff42da42d5575"
    end
    on_intel do
      url "https://github.com/usegeekthing/ugt/releases/download/v0.3.4/ugt-darwin-amd64"
      sha256 "a813385115c9ec497d60d543982c2078f392839da5913352a117d4faa3585135"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usegeekthing/ugt/releases/download/v0.3.4/ugt-linux-arm64"
      sha256 "0f9461907829650e96d8d54ed44d75f8a15363626c277a50531aa8450288fc75"
    end
    on_intel do
      url "https://github.com/usegeekthing/ugt/releases/download/v0.3.4/ugt-linux-amd64"
      sha256 "5dd399621761672c8b18378cc2d6434a532e4b720f60f10f08636d5a539861d1"
    end
  end

  def install
    bin.install Dir["ugt-*"].first => "ugt"
  end

  test do
    assert_match "ugt #{version}", shell_output("#{bin}/ugt version")
  end
end
