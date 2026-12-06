class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.17.0/bl_darwin_arm64.tar.gz"
      sha256 "337fc5d3c72821c394947426a48f774964162dac6ea0619705dbf37c7ab77162"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.17.0/bl_darwin_amd64.tar.gz"
      sha256 "cffe0c6e6d5614dcc335c63a8fff0ff0492aeba53431808ea776ff54c9a2f4bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.17.0/bl_linux_arm64.tar.gz"
      sha256 "a52fd493d3a45a31f0b88410d9a0cea4e7aeb80a18ff173483461a6389eb39a7"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.17.0/bl_linux_amd64.tar.gz"
      sha256 "876d44b6ade32437fe39052aed50aa0d3961b3c34e7a75941c32fdb5b62c3a07"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
