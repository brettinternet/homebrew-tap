class Hum < Formula
  desc "Local development process supervisor"
  homepage "https://github.com/brettinternet/hum"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/hum/releases/download/v0.22.0/hum-0.22.0-macos-arm64.tar.gz"
      sha256 "98eccf7e791124863e10e284747982b3081d79ae2734eb9ddad7c021621c9c31"
    end
    on_intel do
      url "https://github.com/brettinternet/hum/releases/download/v0.22.0/hum-0.22.0-macos-x64.tar.gz"
      sha256 "003a85ff940b9954187658de35f5d7a12cb4c9ac58df008825717aeb0280b535"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/hum/releases/download/v0.22.0/hum-0.22.0-linux-arm64.tar.gz"
      sha256 "1bb5d2903dd1c41a1363bc1a4d995c4022a0fe386f2955660bb15d2b1b0560c9"
    end
    on_intel do
      url "https://github.com/brettinternet/hum/releases/download/v0.22.0/hum-0.22.0-linux-x64.tar.gz"
      sha256 "5ad541950e3afa63a473d279f414c003dd10d99aa61602bc6a7a0abd0218677e"
    end
  end

  def install
    bin.install "hum"
    man1.install "hum.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hum --version")
  end
end
