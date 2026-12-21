class Noon < Formula
  desc "Local-first repository job scheduler"
  homepage "https://github.com/brettinternet/noon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/noon/releases/download/v0.23.1/noon-v0.23.1-macos-arm64.tar.gz"
      sha256 "34fbf4c2da1337afb8daa1bc473f5abc71bd31664903c9639f5896b9dc2c80e0"
    end
    on_intel do
      url "https://github.com/brettinternet/noon/releases/download/v0.23.1/noon-v0.23.1-macos-x64.tar.gz"
      sha256 "480daeb98a63db605ef2a45c9e02360fecd46c4f8d0464ada46e221e393b5790"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/noon/releases/download/v0.23.1/noon-v0.23.1-linux-arm64.tar.gz"
      sha256 "3177656b909b91170b637ce15d759224c9c4435b31614dea25d1c8b00562fae5"
    end
    on_intel do
      url "https://github.com/brettinternet/noon/releases/download/v0.23.1/noon-v0.23.1-linux-x64.tar.gz"
      sha256 "93821f3db1405e2c8c95d26ec3b6e6297dba975a06b0df3122df64a85c1522d7"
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
