class Acred < Formula
  desc "Fill saved credentials and TOTP codes in Chrome for people and coding agents"
  homepage "https://github.com/brettinternet/acred"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.0/acred-v0.1.0-macos-arm64.tar.gz"
      sha256 "6f76565010831294b5c1ed118b8bbba9073ac6f846f9113614ff7b0b7dcd6af8"
    end
    on_intel do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.0/acred-v0.1.0-macos-x64.tar.gz"
      sha256 "d22874c24972b5f55137c3391bf6c5322167f601126aab7f8c67c7300d281e9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.0/acred-v0.1.0-linux-arm64.tar.gz"
      sha256 "1d70ce3069460515eeecfef10cf157a0277a591d6a551e7fba4d126a180375bc"
    end
    on_intel do
      url "https://github.com/brettinternet/acred/releases/download/v0.1.0/acred-v0.1.0-linux-x64.tar.gz"
      sha256 "1a8ff93c6a70e36453513d341722319c69bce182a278e624caf54b22794f39c6"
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
