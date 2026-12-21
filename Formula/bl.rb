class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.21.0/bl_darwin_arm64.tar.gz"
      sha256 "10db93c95569f5c01b4f04e9441baaf5a1d1fc3c83857cf747405e9d37cd6e75"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.21.0/bl_darwin_amd64.tar.gz"
      sha256 "6622b646c4b0be24fa279e08142eeb8a5a3c8162e0adecafb4f56be333d4a051"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.21.0/bl_linux_arm64.tar.gz"
      sha256 "cf96926307e6934efebba46dd4d889c1d6ec619f93dd2b605b59aa629e17d83e"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.21.0/bl_linux_amd64.tar.gz"
      sha256 "c2b6131f53728c1d0a644366b436f17b7499631568bc6f9ce713eb18b61177d3"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
