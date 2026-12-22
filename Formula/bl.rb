class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.23.0/bl_darwin_arm64.tar.gz"
      sha256 "275906c80b7c3fb147aa4228a6f3d9d0fc742745498af0f6ca58f77d8e7b7156"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.23.0/bl_darwin_amd64.tar.gz"
      sha256 "6ee8b7c368548d924259e291b6e54f2310d2daf13f0caef5d198065da32ae0d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.23.0/bl_linux_arm64.tar.gz"
      sha256 "ab22bb5bf4ab30503265137a540ec171c6e6588274f92e45fa82b5a8618668d7"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.23.0/bl_linux_amd64.tar.gz"
      sha256 "7962c7513c03f661bb39dbf086ef74360b557612c621d22acb02fa18cd0a1dc9"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
