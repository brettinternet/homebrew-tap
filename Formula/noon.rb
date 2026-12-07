class Noon < Formula
  desc "Local-first repository job scheduler"
  homepage "https://github.com/brettinternet/noon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brettinternet/noon/releases/download/v0.22.0/noon-v0.22.0-macos-arm64.tar.gz"
      sha256 "f7f067baec70669bd11ba794032a852807efdd001605631e2890efd964fc3ee1"
    end
    on_intel do
      url "https://github.com/brettinternet/noon/releases/download/v0.22.0/noon-v0.22.0-macos-x64.tar.gz"
      sha256 "771a31d373cfceb3f5f1d7d939907d925a273dd47af095941980be59c1c085db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettinternet/noon/releases/download/v0.22.0/noon-v0.22.0-linux-arm64.tar.gz"
      sha256 "cc4db4a220f731586371070dd7cbc5b3e005694538b9cffe3d4e1abe0579ae34"
    end
    on_intel do
      url "https://github.com/brettinternet/noon/releases/download/v0.22.0/noon-v0.22.0-linux-x64.tar.gz"
      sha256 "855d705a16dffc0d9f54bf3de0e69140c54a27ce43ba9b071a1a13737055fddf"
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
