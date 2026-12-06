class Noon < Formula
  desc "Local-first repository job scheduler"
  homepage "https://github.com/brettinternet/noon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/noon/releases/download/v0.21.0/noon-v0.21.0-macos-arm64.tar.gz"
      sha256 "a7cf767e03a514f47ac7e7fae99654c93d77c16629a792a8d8732fd90c142153"
    end
    on_intel do
      url "https://github.com/brettinternet/noon/releases/download/v0.21.0/noon-v0.21.0-macos-x64.tar.gz"
      sha256 "4f1e09fc852df80cae9b9cde0dced99961662e55831aedc07de6f750604c55f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/noon/releases/download/v0.21.0/noon-v0.21.0-linux-arm64.tar.gz"
      sha256 "2b2c35366f1c928546a2979092598635b588849569805be8b08463f21b13dc8d"
    end
    on_intel do
      url "https://github.com/brettinternet/noon/releases/download/v0.21.0/noon-v0.21.0-linux-x64.tar.gz"
      sha256 "2df604b4657b6f414dc1dc16865dafd746603d1393f17e4fab8bac9d8523ecdf"
    end
  end

  def install
    # Homebrew strips the archive's single top-level bin directory.
    bin.install "noon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noon --version")

    home = testpath/"home"
    config = testpath/"config"
    state = testpath/"noon-state"
    home.mkpath
    config.mkpath
    ENV["HOME"] = home.to_s
    ENV["XDG_CONFIG_HOME"] = config.to_s
    ENV["XDG_STATE_HOME"] = (testpath/"xdg-state").to_s
    ENV["NOON_STATE_DIR"] = state.to_s
    project = testpath/"project"
    project.mkpath
    (project/"noon.yaml").write <<~YAML
      version: 1
      jobs:
        homebrew-smoke:
          schedule: every day at 2am
          run: [sh, -c, "printf ran > homebrew-smoke-job-ran"]
    YAML
    ENV["NOON_PROJECT"] = project.to_s
    system bin/"noon"
    refute((project/"homebrew-smoke-job-ran").exist?)
    refute(state.exist?)
    refute((home/"Library/LaunchAgents/io.github.brettinternet.noon.plist").exist?)
    refute((config/"systemd/user/noon.service").exist?)
  end
end
