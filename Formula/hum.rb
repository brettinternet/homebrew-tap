class Hum < Formula
  desc "Local development process supervisor"
  homepage "https://github.com/brettinternet/hum"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/hum/releases/download/v0.21.0/hum-0.21.0-macos-arm64.tar.gz"
      sha256 "dc181e556bac3cecebdffe860c96323a0e51d692bd21746df1a105ff37a34aae"
    end
    on_intel do
      url "https://github.com/brettinternet/hum/releases/download/v0.21.0/hum-0.21.0-macos-x64.tar.gz"
      sha256 "d059e9bbbaf5e78fdb9e5117d68b92531e00cef527f98a00ea550340aa4c57df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/hum/releases/download/v0.21.0/hum-0.21.0-linux-arm64.tar.gz"
      sha256 "b2c6d33fa9c0971d2a075c1fa5fbcc4e878ad6e48d4ff42dda4b8fbb19fa6779"
    end
    on_intel do
      url "https://github.com/brettinternet/hum/releases/download/v0.21.0/hum-0.21.0-linux-x64.tar.gz"
      sha256 "e9ef8be948bcb7faf300dfb8af47f802b32a7caee0e61c4a369424f8f2ce4320"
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
