class Bl < Formula
  desc "Keyboard-first terminal backlog for people and coding agents"
  homepage "https://github.com/brettinternet/backlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.25.0/bl_darwin_arm64.tar.gz"
      sha256 "2823d488ba115c0722ae4cad9659c78d4eac280bbebfa63769360ceab7bdfeea"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.25.0/bl_darwin_amd64.tar.gz"
      sha256 "682517997bb705b4b9d9dc041c0fe220f9aa0d5ce982e765a3fd6608c3fd0e98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/backlog/releases/download/v0.25.0/bl_linux_arm64.tar.gz"
      sha256 "33103d181945a77a721054668238fc6f1aacda5b008589693ef69a2af737b231"
    end
    on_intel do
      url "https://github.com/brettinternet/backlog/releases/download/v0.25.0/bl_linux_amd64.tar.gz"
      sha256 "a48d0f0c13f750590de0b66dba8054ea63548ccc1e9fafef4dff961d1a92cef9"
    end
  end

  def install
    bin.install "bl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bl --version")
  end
end
