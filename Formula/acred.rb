class Acred < Formula
  desc "Fill saved credentials and TOTP codes in Chrome for people and coding agents"
  homepage "https://github.com/brettinternet/acred"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.1/acred-v0.1.1-macos-arm64.tar.gz"
      sha256 "b82220c72cbc01edd28d0a555c31ea63db92d0eff22916f52a1d2386d8e7ef4a"
    end
    on_intel do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.1/acred-v0.1.1-macos-x64.tar.gz"
      sha256 "90cbc4dcd65dca7732948ad6615f215b75c145fa3d5457730f5f1a108319bfbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.1/acred-v0.1.1-linux-arm64.tar.gz"
      sha256 "a590073f52a38455e19f9cbaf1dc13097d2ff3db8987c6cf58cfbb3ecca86b05"
    end
    on_intel do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.1/acred-v0.1.1-linux-x64.tar.gz"
      sha256 "349bc8069383ac6240e7daa9621260454e870e4c13a4fb49d1d027283daff577"
    end
  end

  def install
    if OS.mac?
      # The keychain opens only to the signed bundle, which bin/acred links into.
      prefix.install "acred.app", "bin"
    else
      # Homebrew strips the archive's single top-level bin directory.
      bin.install "acred"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acred --version")
  end
end
