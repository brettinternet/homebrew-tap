class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.1/bl_darwin_arm64.tar.gz"
      sha256 "46663bf711a666d34e938fb4b2d3275745fe03d156996068097fd10bcfb9e1b3"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.1/bl_darwin_amd64.tar.gz"
      sha256 "b89c6be3ce5a07d846d5b1e3b42489dfe0340e5bbbeb3c6ab9ec0ef71dc8fd75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.1/bl_linux_arm64.tar.gz"
      sha256 "25775af364c9906362f9117f6fbe0cde4ac17619beffa3632e2b3a18208a1f13"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.24.1/bl_linux_amd64.tar.gz"
      sha256 "3efc8559a1ad241a73ec89776f1e7d9bc63cf68c2246875e4e974dd1b019ae1f"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
