class Tell < Formula
  desc "Send one notification to a person or message to an agent"
  homepage "https://github.com/brettinternet/tell"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/tell/releases/download/v0.11.2/tell-v0.11.2-macos-arm64.tar.gz"
      sha256 "72da92618ca84d560d8953831bd1e5be8fe98d54fd8f889f8c7dd29e78a66ffe"
    end
    on_intel do
      url "https://github.com/brettinternet/tell/releases/download/v0.11.2/tell-v0.11.2-macos-x64.tar.gz"
      sha256 "fbf60131121d8ce464785dcd0241c1dee0db49d45f8e4c3ed663442231f64445"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/tell/releases/download/v0.11.2/tell-v0.11.2-linux-arm64.tar.gz"
      sha256 "847d57f3eeb4ff3edcbc51bf31a3e5362c135d0c480521f8b1a5e9b47471d4ef"
    end
    on_intel do
      url "https://github.com/brettinternet/tell/releases/download/v0.11.2/tell-v0.11.2-linux-x64.tar.gz"
      sha256 "3c12131e1ce72e87ab737573a519f6e2d5b135f65a7130d28bbd39c445d86fe7"
    end
  end

  def install
    if File.exist?("Tell.app")
      # macOS archives hold bin/tell and Tell.app; tell finds the app beside
      # bin/ of its resolved path.
      bin.install "bin/tell"
      prefix.install "Tell.app"
    else
      # Homebrew strips the archive's single top-level bin directory.
      bin.install "tell"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tell --version")
  end
end
