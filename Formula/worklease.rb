class Worklease < Formula
  desc "Coordinate task and resource leases across local workers"
  homepage "https://github.com/brettinternet/worklease"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/worklease/releases/download/v1.16.0/worklease-v1.16.0-macos-arm64.tar.gz"
      sha256 "e81b2512dbf6c1e327a90e0ce5a69d95c0aaa7cd5774a01e0f136a46a9399d02"
    end
    on_intel do
      url "https://github.com/brettinternet/worklease/releases/download/v1.16.0/worklease-v1.16.0-macos-x64.tar.gz"
      sha256 "fa4eebebc3b54b502e4bda6c4e9044e31a25b0357a2851d06ca09a2983689e81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/worklease/releases/download/v1.16.0/worklease-v1.16.0-linux-arm64.tar.gz"
      sha256 "876196e5d956392b6b829b9703b2a115bda8d735759506cb88a879ae02de6214"
    end
    on_intel do
      url "https://github.com/brettinternet/worklease/releases/download/v1.16.0/worklease-v1.16.0-linux-x64.tar.gz"
      sha256 "6abe40e35c3ec02840240da26ee64d0ce064d7c7e989eb81c61276fa10e42ac8"
    end
  end

  def install
    bin.install "bin/worklease"
    man1.install "share/man/man1/worklease.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/worklease version")
  end
end
