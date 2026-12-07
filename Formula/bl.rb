class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.19.0/bl_darwin_arm64.tar.gz"
      sha256 "13232872d0bdf5c33394098c853276f649fcd01d5ba6fb37cd0ffa0e5c25c4fb"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.19.0/bl_darwin_amd64.tar.gz"
      sha256 "75a4edcd09fd4bd7c297f5423d422b3fe19c9bcf2f5b64ac58912bb0db6d10a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.19.0/bl_linux_arm64.tar.gz"
      sha256 "481afc8df64744fd9074315f7f4336346d19e4be370b2cbf1b051f372ff7e022"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.19.0/bl_linux_amd64.tar.gz"
      sha256 "1d0539b0e888206bd48efa00156087a3e318d12f424f33fa5e3f46170700d36f"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
