class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.20.0/bl_darwin_arm64.tar.gz"
      sha256 "c4c2a9d7dda39ca249603be2b7a20ea1330137fbecc1cd08cf0792529a020cd6"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.20.0/bl_darwin_amd64.tar.gz"
      sha256 "eee7f50e6a1fdee08c48084d352f21612533c6e58bf311beb304efda9d6c93b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.20.0/bl_linux_arm64.tar.gz"
      sha256 "758d9f36c08bea591af476f7987d513d186b4206d124af14fed20c640a7a25fe"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.20.0/bl_linux_amd64.tar.gz"
      sha256 "1beff72556f0979736ccbd74db50c4dae8cc5aa9f63847d61126c51493b29cc6"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
