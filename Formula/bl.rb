class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.22.0/bl_darwin_arm64.tar.gz"
      sha256 "a172a2936b2bdf142b7034cb0b7e7a24bfa8f9bb828f3d37334f0c30d40dafec"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.22.0/bl_darwin_amd64.tar.gz"
      sha256 "6ef768705b1781b39c229410831b820d919938d1b8802cf30bf66853ea69a94a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.22.0/bl_linux_arm64.tar.gz"
      sha256 "765061a76863f6c2a4167f2ec53343e2378cea81e907f15fe66fd6f222bf0408"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.22.0/bl_linux_amd64.tar.gz"
      sha256 "8272d5187befe005461f845c915b01f96b018401ab70da53d3db0f014d270f6c"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
