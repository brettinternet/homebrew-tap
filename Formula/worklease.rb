class Worklease < Formula
  desc "Coordinate task and resource leases across local workers"
  homepage "https://github.com/brettinternet/worklease"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/worklease/releases/download/v1.15.0/worklease-v1.15.0-macos-arm64.tar.gz"
      sha256 "b376c867e2face67579f1f93b0dcdf6af9a8a28042b55fd1be3d651a32f9c576"
    end
    on_intel do
      url "https://github.com/brettinternet/worklease/releases/download/v1.15.0/worklease-v1.15.0-macos-x64.tar.gz"
      sha256 "c46f29ca0c4c9a3c14dd2b9d30d5a672f977474eb020849833f24f6559d0054d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/worklease/releases/download/v1.15.0/worklease-v1.15.0-linux-arm64.tar.gz"
      sha256 "9ea0a490c88f65ca3effbeb2a220c6224ce49c69076da922fd7491de191c6d7a"
    end
    on_intel do
      url "https://github.com/brettinternet/worklease/releases/download/v1.15.0/worklease-v1.15.0-linux-x64.tar.gz"
      sha256 "3fea273c35ddde995c2c8e7c0f7710c184d5637c32fa48249e4744e06cff15fe"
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
