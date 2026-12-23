class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.0/bl_darwin_arm64.tar.gz"
      sha256 "23f5937b719b71c792bde99267a83545626940cc971fcd62ef2c75efec9778ff"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.0/bl_darwin_amd64.tar.gz"
      sha256 "4e1c37b9b31cce3c3641cad98bf6bbf51206350baf48ae2e984dc00fb45deaee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.0/bl_linux_arm64.tar.gz"
      sha256 "872397be592313bf5f6596f8cb0abef6d96468b2d818d06b52060293caafd1ec"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.0/bl_linux_amd64.tar.gz"
      sha256 "c1dff0d78656786b9cbca0dee738b25aa433a9bd4236bc7d149dc51a334f7aee"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
